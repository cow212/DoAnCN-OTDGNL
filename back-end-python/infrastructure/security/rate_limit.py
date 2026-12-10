"""Infrastructure: giới hạn số lần gọi trong một giờ theo khóa (địa chỉ máy), lưu trong bộ nhớ tiến trình."""
import os
import threading
import time


class RateLimiter:
    def __init__(self, env_name: str, default: int, window_seconds: int = 3600):
        self.limit = int(os.getenv(env_name, str(default)))
        self.window = window_seconds
        self._lock = threading.Lock()
        self._hits: dict = {}

    def allow(self, key: str) -> bool:
        now = time.time()
        with self._lock:
            if len(self._hits) > 1000:  # dọn khóa cũ để từ điển không phình mãi
                self._hits = {k: v for k, v in self._hits.items() if v and v[-1] > now - self.window}
            recent = [t for t in self._hits.get(key, []) if t > now - self.window]
            allowed = len(recent) < self.limit
            if allowed:
                recent.append(now)
            self._hits[key] = recent
            return allowed
