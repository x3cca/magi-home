package port;

import android.view.MotionEvent;
import android.view.ViewConfiguration;
import jp.co.evangelion.nervhome.Workspace;
import jp.co.evangelion.nervhome.selector.a.PortAnim;

/** Take over the visible page turn while the workspace's live children are hidden. */
public final class PageTouch {
    private final Workspace ws;
    private boolean tracking, single;
    private float x, y;

    public PageTouch(Workspace ws) { this.ws = ws; }

    public boolean touch(MotionEvent event, boolean turning) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            tracking = turning && PortAnim.grab();
            if (turning && !tracking) {
                // The wheel has stopped. End the fade so normal dragging can start.
                W.Trade landing = W.trade;
                if (landing != null && !landing.out && landing.ws == ws) landing.finish();
            }
            single = true;
            x = event.getX();
            y = event.getY();
        }
        if (!tracking) return false;
        if (event.getPointerCount() > 1) single = false;
        float dx = event.getX() - x, dy = event.getY() - y;
        if (single && (action == MotionEvent.ACTION_MOVE || action == MotionEvent.ACTION_UP))
            PortAnim.drag(dx * W.deg(ws));
        if (action == MotionEvent.ACTION_CANCEL || action == MotionEvent.ACTION_UP) {
            tracking = false;
            int slop = ViewConfiguration.get(ws.getContext()).getScaledTouchSlop();
            boolean swipe = single && action == MotionEvent.ACTION_UP &&
                    Math.abs(dx) > Math.max(2 * slop, Math.abs(dy));
            ws.portResume(swipe ? (dx < 0 ? 1 : -1) : 0);
        }
        return true;
    }
}
