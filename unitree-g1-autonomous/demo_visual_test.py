#!/usr/bin/env python3
import argparse
import os
import time
import threading
from datetime import datetime

import cv2

from ai_vision import GeminiVisionAnalyzer
from camera_module import CameraCapture


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description="Visual demo test with webcam + Gemini decision overlay")
    parser.add_argument("--duration", type=int, default=120, help="Demo duration in seconds")
    parser.add_argument("--camera-index", type=int, default=0, help="Webcam index")
    parser.add_argument("--query-interval", type=float, default=1.2, help="Seconds between Gemini queries")
    parser.add_argument("--output", type=str, default="", help="Output MP4 path")
    parser.add_argument("--fps", type=float, default=20.0, help="Output video FPS")
    parser.add_argument("--no-preview", action="store_true", help="Disable live preview window")
    parser.add_argument("--allow-mock", action="store_true", help="Allow mock mode if API init fails")
    parser.add_argument("--no-record", action="store_true", help="Show live preview only (no video file written)")
    parser.add_argument("--enable-local-person-detector", action="store_true", default=True,
                        help="Use local OpenCV person detector as fallback/overlay")
    parser.add_argument("--detect-every-n-frames", type=int, default=5,
                        help="Run local person detector every N frames")
    return parser


def action_color(action: str):
    mapping = {
        "move_forward": (80, 210, 80),
        "turn_left": (255, 210, 70),
        "turn_right": (255, 170, 70),
        "move_backward": (90, 170, 255),
        "stop": (90, 90, 255),
    }
    return mapping.get(action, (180, 180, 180))


def ensure_output_path(output_arg: str) -> str:
    if output_arg:
        out_path = output_arg
    else:
        ts = datetime.now().strftime("%Y%m%d_%H%M%S")
        out_path = f"/home/ubuntu/VLA/logs/module1/module1_visual_demo_{ts}.mp4"
    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    return out_path


def wrap_text(text: str, max_chars: int, max_lines: int):
    words = (text or "").split()
    if not words:
        return [""]
    lines = []
    current = words[0]
    for word in words[1:]:
        candidate = f"{current} {word}"
        if len(candidate) <= max_chars:
            current = candidate
        else:
            lines.append(current)
            current = word
            if len(lines) >= max_lines - 1:
                break
    lines.append(current)
    if len(lines) > max_lines:
        lines = lines[:max_lines]
    if len(lines) == max_lines and len(" ".join(words)) > len(" ".join(lines)):
        lines[-1] = (lines[-1][: max(0, max_chars - 3)] + "...") if len(lines[-1]) >= max_chars else (lines[-1] + "...")
    return lines


def draw_panel(
    frame,
    decision,
    ai_status,
    elapsed,
    duration,
    query_interval,
    person_count=0,
    source="",
    gemini_decision=None,
    gemini_error="",
):
    h, w = frame.shape[:2]
    overlay = frame.copy()
    cv2.rectangle(overlay, (0, 0), (w, 250), (20, 24, 28), -1)
    cv2.addWeighted(overlay, 0.5, frame, 0.5, 0, frame)

    title = "UNITREE G1 VISUAL DEMO"
    cv2.putText(frame, title, (20, 34), cv2.FONT_HERSHEY_DUPLEX, 0.95, (245, 245, 245), 2, cv2.LINE_AA)

    if decision:
        action = decision.get("action", "stop")
        reason = decision.get("reason", "")
        confidence = float(decision.get("confidence", 0.0) or 0.0)
    else:
        action = "waiting"
        reason = "Gathering first AI decision"
        confidence = 0.0

    color = action_color(action)
    cv2.putText(frame, f"FINAL ACTION: {action}", (20, 70), cv2.FONT_HERSHEY_SIMPLEX, 0.9, color, 2, cv2.LINE_AA)
    cv2.putText(frame, f"CONF: {confidence:.2f}", (20, 102), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (230, 230, 230), 2, cv2.LINE_AA)

    reason_lines = wrap_text(reason, max_chars=62, max_lines=3)
    cv2.putText(frame, "REASON:", (20, 130), cv2.FONT_HERSHEY_SIMPLEX, 0.58, (210, 210, 210), 1, cv2.LINE_AA)
    for idx, line in enumerate(reason_lines):
        cv2.putText(
            frame,
            line,
            (120, 130 + (idx * 20)),
            cv2.FONT_HERSHEY_SIMPLEX,
            0.56,
            (210, 210, 210),
            1,
            cv2.LINE_AA,
        )

    gem_action = "none"
    if gemini_decision:
        gem_action = gemini_decision.get("action", "none")
    cv2.putText(frame, f"GEMINI ACTION: {gem_action}", (20, 196), cv2.FONT_HERSHEY_SIMPLEX, 0.72, (170, 220, 255), 2, cv2.LINE_AA)

    if gemini_error:
        err_text = gemini_error.replace("\n", " ")
        if len(err_text) > 56:
            err_text = err_text[:53] + "..."
        cv2.putText(frame, f"GEMINI ERR: {err_text}", (20, 224), cv2.FONT_HERSHEY_SIMPLEX, 0.62, (120, 160, 255), 2, cv2.LINE_AA)

    badge_text = "GEMINI LIVE" if (gemini_decision and not gemini_error) else "GEMINI BLOCKED"
    badge_color = (80, 210, 80) if badge_text == "GEMINI LIVE" else (70, 95, 255)
    cv2.rectangle(frame, (w - 260, 196), (w - 20, 246), badge_color, -1)
    cv2.putText(frame, badge_text, (w - 246, 228), cv2.FONT_HERSHEY_DUPLEX, 0.8, (255, 255, 255), 2, cv2.LINE_AA)

    bar_w = int((elapsed / max(duration, 1)) * (w - 40))
    bar_w = max(0, min(w - 40, bar_w))
    cv2.rectangle(frame, (20, h - 24), (w - 20, h - 12), (55, 55, 55), -1)
    cv2.rectangle(frame, (20, h - 24), (20 + bar_w, h - 12), color, -1)

    cv2.putText(frame, f"AI: {ai_status}", (w - 250, 34), cv2.FONT_HERSHEY_SIMPLEX, 0.55, (200, 220, 255), 1, cv2.LINE_AA)
    cv2.putText(frame, f"{elapsed:5.1f}s / {duration}s", (w - 250, 58), cv2.FONT_HERSHEY_SIMPLEX, 0.62, (245, 245, 245), 2, cv2.LINE_AA)
    cv2.putText(frame, f"Q interval: {query_interval:.1f}s", (w - 250, 84), cv2.FONT_HERSHEY_SIMPLEX, 0.52, (220, 220, 220), 1, cv2.LINE_AA)
    cv2.putText(frame, f"People: {person_count}", (w - 250, 108), cv2.FONT_HERSHEY_SIMPLEX, 0.55, (200, 255, 200), 1, cv2.LINE_AA)
    if source:
        cv2.putText(frame, f"Source: {source}", (w - 250, 130), cv2.FONT_HERSHEY_SIMPLEX, 0.5, (210, 210, 210), 1, cv2.LINE_AA)


def has_person_keywords(text: str) -> bool:
    low = (text or "").lower()
    return any(tok in low for tok in ["person", "people", "human", "someone", "pedestrian"])


def main():
    args = build_parser().parse_args()

    camera = CameraCapture(camera_index=args.camera_index, use_mock_if_unavailable=True)
    if not camera.initialize():
        raise RuntimeError("Camera initialization failed")

    analyzer = GeminiVisionAnalyzer(allow_mock_if_unavailable=args.allow_mock)
    ai_ok = analyzer.initialize()
    ai_status = "live" if ai_ok else "init_failed"

    hog = None
    if args.enable_local_person_detector:
        hog = cv2.HOGDescriptor()
        hog.setSVMDetector(cv2.HOGDescriptor_getDefaultPeopleDetector())

    out_path = ensure_output_path(args.output) if not args.no_record else ""

    frame = camera.capture_frame()
    if frame is None:
        raise RuntimeError("Failed to capture initial frame")

    h, w = frame.shape[:2]
    writer = None
    if not args.no_record:
        writer = cv2.VideoWriter(
            out_path,
            cv2.VideoWriter_fourcc(*"mp4v"),
            args.fps,
            (w, h),
        )
        if not writer.isOpened():
            raise RuntimeError(f"Could not open video writer for {out_path}")

    mode = "preview-only" if args.no_record else f"recording to {out_path}"
    print(f"Starting visual demo ({mode}). Press 'q' or ESC to stop.")

    start = time.time()
    last_query = 0.0
    decision = None
    gemini_decision = None
    ai_busy = False
    pending_pil = None
    state_lock = threading.Lock()
    stop_event = threading.Event()
    frame_count = 0
    last_rects = []
    last_person_count = 0
    person_source = "none"
    last_printed_action = None
    last_printed_reason = None
    last_printed_gem_action = None
    last_printed_gem_reason = None
    last_gemini_error = ""
    last_printed_people = -1

    def ai_worker():
        nonlocal decision, gemini_decision, ai_status, ai_busy, pending_pil
        while not stop_event.is_set():
            pil_img = None
            with state_lock:
                if pending_pil is not None and ai_busy:
                    pil_img = pending_pil
                    pending_pil = None
            if pil_img is None:
                time.sleep(0.01)
                continue
            result = analyzer.analyze_image(pil_img)
            with state_lock:
                if result:
                    decision = result
                    gemini_decision = result
                    ai_status = "live"
                else:
                    ai_status = "no_response"
                ai_busy = False

    worker = None
    if ai_ok:
        worker = threading.Thread(target=ai_worker, daemon=True)
        worker.start()

    try:
        while True:
            now = time.time()
            elapsed = now - start
            if elapsed >= args.duration:
                break

            frame = camera.capture_frame()
            if frame is None:
                continue

            frame_count += 1

            if hog is not None and (frame_count % max(1, args.detect_every_n_frames) == 0):
                rects, _weights = hog.detectMultiScale(frame, winStride=(8, 8), padding=(16, 16), scale=1.05)
                last_rects = rects
                last_person_count = len(rects)

            if last_person_count > 0:
                for (x, y, ww, hh) in last_rects:
                    cv2.rectangle(frame, (x, y), (x + ww, y + hh), (80, 220, 255), 2)

            local_override = None
            if last_person_count > 0:
                local_override = {
                    "action": "stop",
                    "reason": f"Local detector: detected {last_person_count} person(s) in view.",
                    "confidence": 0.95,
                }
                person_source = "local-detector"

            if ai_ok and (now - last_query >= args.query_interval):
                pil_img = camera.frame_to_pil(frame)
                if pil_img is None:
                    ai_status = "frame_convert_fail"
                else:
                    with state_lock:
                        if not ai_busy:
                            pending_pil = pil_img
                            ai_busy = True
                            ai_status = "querying"
                last_query = now

            shown_decision = local_override or decision
            with state_lock:
                current_gemini_decision = gemini_decision
                current_gemini_error = getattr(analyzer, "last_error", "")
            if shown_decision and shown_decision.get("action"):
                act = shown_decision.get("action")
                rsn = shown_decision.get("reason", "")
                if act != last_printed_action or rsn != last_printed_reason:
                    print(f"[demo] action={act} reason={rsn}", flush=True)
                    last_printed_action = act
                    last_printed_reason = rsn

            if current_gemini_decision and current_gemini_decision.get("action"):
                gact = current_gemini_decision.get("action")
                grsn = current_gemini_decision.get("reason", "")
                if gact != last_printed_gem_action or grsn != last_printed_gem_reason:
                    print(f"[demo] gemini_action={gact} gemini_reason={grsn}", flush=True)
                    last_printed_gem_action = gact
                    last_printed_gem_reason = grsn

            if current_gemini_error and current_gemini_error != last_gemini_error:
                print(f"[demo] gemini_error={current_gemini_error}", flush=True)
                last_gemini_error = current_gemini_error

            if last_person_count != last_printed_people:
                print(f"[demo] people_detected={last_person_count}", flush=True)
                last_printed_people = last_person_count

            if shown_decision and has_person_keywords(shown_decision.get("reason", "")):
                cv2.putText(frame, "PERSON DETECTED", (20, 246), cv2.FONT_HERSHEY_DUPLEX, 0.9, (90, 90, 255), 2, cv2.LINE_AA)

            source = person_source if local_override else ("gemini" if decision else "none")
            draw_panel(
                frame,
                shown_decision,
                ai_status,
                elapsed,
                args.duration,
                args.query_interval,
                last_person_count,
                source,
                current_gemini_decision,
                current_gemini_error,
            )
            if writer is not None:
                writer.write(frame)

            if not args.no_preview:
                cv2.imshow("G1 Visual Demo", frame)
                key = cv2.waitKey(1) & 0xFF
                if key == 27 or key == ord("q"):
                    break

    finally:
        stop_event.set()
        if worker is not None:
            worker.join(timeout=2.0)
        if writer is not None:
            writer.release()
        camera.release()
        if not args.no_preview:
            cv2.destroyAllWindows()

    if out_path:
        print(f"Saved demo video: {out_path}")
    else:
        print("Demo ended (no file saved).")


if __name__ == "__main__":
    main()
