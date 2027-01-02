import Toybox.Lang;
import Toybox.WatchUi;

class TaskDetailDelegate extends WatchUi.BehaviorDelegate {

    private var _task as Dictionary;
    private var _item as WatchUi.MenuItem;

    function initialize(task as Dictionary, item as WatchUi.MenuItem) {
        BehaviorDelegate.initialize();
        _task = task;
        _item = item;
    }

    // Stuknięcie (dotyk) lub przycisk Select przełącza stan zadania
    function onSelect() as Boolean {
        var id = _task["id"] as String;
        var done = !TaskList.isDone(id);
        TaskList.setDone(id, done);
        _task["done"] = done;
        _item.setSubLabel(TaskList.statusText(done));
        WatchUi.requestUpdate();
        return true;
    }

    function onBack() as Boolean {
        WatchUi.popView(WatchUi.SLIDE_RIGHT);
        return true;
    }

    function onHold(evt as WatchUi.ClickEvent) as Boolean {
        TaskList.deleteTask(_task["id"] as String);
        WatchUi.popView(WatchUi.SLIDE_RIGHT);
        WatchUi.switchToView(TaskList.buildMenu(), new TaskMenuDelegate(), WatchUi.SLIDE_IMMEDIATE);
        return true;
    }
}
