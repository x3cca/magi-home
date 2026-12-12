package port;

import android.view.MotionEvent;
import android.view.ViewConfiguration;
import java.util.ArrayDeque;
import jp.co.evangelion.nervhome.Workspace;

/** Own only gestures that start while Workspace is swallowing touches during a turn. */
public final class SwipeQueue implements Runnable {
    private final Workspace ws;
    private final ArrayDeque<Integer> pending = new ArrayDeque<>();
    private boolean tracking, single;
    private float x, y;

    public SwipeQueue(Workspace ws) { this.ws = ws; }

    public boolean touch(MotionEvent event, boolean turning) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            tracking = turning || !pending.isEmpty();
            single = true;
            x = event.getX();
            y = event.getY();
        }
        // Keep the whole stream even if the previous page lands before UP.
        if (!tracking) return false;
        if (event.getPointerCount() > 1) single = false;
        if (action == MotionEvent.ACTION_CANCEL) tracking = false;
        if (action == MotionEvent.ACTION_UP) {
            tracking = false;
            float dx = event.getX() - x, dy = event.getY() - y;
            int slop = ViewConfiguration.get(ws.getContext()).getScaledTouchSlop();
            if (single && Math.abs(dx) > Math.max(2 * slop, Math.abs(dy))) {
                pending.addLast(dx < 0 ? 1 : -1);
                if (pending.size() == 1) run();
            }
        }
        return true;
    }

    public void run() {
        if (!ws.isShown() || !ws.hasWindowFocus()) {
            pending.clear();
            return;
        }
        // Finish the incoming fade before starting another turn. Its completion
        // clears the workspace lock, so it must run before the new turn takes it.
        W.Trade landing = W.trade;
        if (landing != null && !landing.out && landing.ws == ws) landing.finish();
        if (ws.portStep(pending.getFirst())) pending.removeFirst();
        if (!pending.isEmpty()) ws.postOnAnimation(this);
    }
}
