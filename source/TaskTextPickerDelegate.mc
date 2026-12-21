import Toybox.Lang;
import Toybox.WatchUi;

class TaskTextPickerDelegate extends WatchUi.TextPickerDelegate {

    function initialize() {
        TextPickerDelegate.initialize();
    }

    function onTextEntered(text as String, changed as Boolean) as Boolean {
        if (changed && TaskList.hasContent(text)) {
            TaskList.addTask(text);
            WatchUi.switchToView(TaskList.buildMenu(), new TaskMenuDelegate(), WatchUi.SLIDE_IMMEDIATE);
        }
        return true;
    }

    function onCancel() as Boolean {
        return true;
    }
}
