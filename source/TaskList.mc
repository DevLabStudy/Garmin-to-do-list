import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

module TaskList {

    const MAX_TASKS = 10;
    const STORAGE_TASKS = "tasks";

    function readTasks() as Array<Dictionary> {
        var stored = Application.Storage.getValue(STORAGE_TASKS);
        if (stored != null && stored instanceof Array) {
            return stored as Array<Dictionary>;
        }

        var out = [] as Array<Dictionary>;
        for (var i = 1; i <= MAX_TASKS; i++) {
            var v = Application.Properties.getValue("task" + i);
            if (v != null && v instanceof String) {
                var title = v as String;
                if (hasContent(title)) {
                    var note = "";
                    var n = Application.Properties.getValue("note" + i);
                    if (n != null && n instanceof String) {
                        note = n as String;
                    }
                    var oldDone = Application.Storage.getValue("done_" + title);
                    out.add({
                        "id" => "seed" + i,
                        "title" => title,
                        "note" => note,
                        "done" => (oldDone instanceof Boolean && oldDone)
                    });
                }
            }
        }
        saveTasks(out);
        return out;
    }

    function saveTasks(tasks as Array<Dictionary>) as Void {
        var serializable = [] as Array<Application.Storage.ValueType>;
        for (var i = 0; i < tasks.size(); i++) {
            var task = tasks[i];
            var id = (task["id"] instanceof String) ? (task["id"] as String) : "";
            var title = (task["title"] instanceof String) ? (task["title"] as String) : "";
            var note = (task["note"] instanceof String) ? (task["note"] as String) : "";
            var done = isTaskDone(task);
            serializable.add({
                "id" => id,
                "title" => title,
                "note" => note,
                "done" => done
            });
        }
        Application.Storage.setValue(STORAGE_TASKS, serializable);
    }

    function addTask(title as String) as Void {
        if (!hasContent(title)) {
            return;
        }
        var tasks = readTasks();
        var next = tasks.size() + 1;
        var id = "custom" + next;
        while (findTaskIndex(tasks, id) >= 0) {
            next++;
            id = "custom" + next;
        }
        tasks.add({ "id" => id, "title" => title, "note" => "", "done" => false });
        saveTasks(tasks);
    }

    function deleteTask(id as String) as Void {
        var tasks = readTasks();
        var index = findTaskIndex(tasks, id);
        if (index >= 0) {
            tasks.remove(tasks[index]);
            saveTasks(tasks);
        }
    }

    function findTaskIndex(tasks as Array<Dictionary>, id as String) as Number {
        for (var i = 0; i < tasks.size(); i++) {
            var task = tasks[i];
            var taskId = task["id"];
            if (taskId instanceof String && (taskId as String).equals(id)) {
                return i;
            }
        }
        return -1;
    }

    function syncSettings() as Void {
        var tasks = readTasks();
        var keep = [] as Array<Dictionary>;

        for (var i = 0; i < tasks.size(); i++) {
            var task = tasks[i];
            var idValue = task["id"];
            if (!(idValue instanceof String)) {
                continue;
            }
            var id = idValue as String;
            if (id.length() < 4 || !(id.substring(0, 4) as String).equals("seed")) {
                keep.add(task);
            }
        }

        for (var j = 1; j <= MAX_TASKS; j++) {
            var v = Application.Properties.getValue("task" + j);
            if (v != null && v instanceof String) {
                var title = v as String;
                if (hasContent(title)) {
                    var note = "";
                    var n = Application.Properties.getValue("note" + j);
                    if (n != null && n instanceof String) {
                        note = n as String;
                    }
                    var oldDone = false;
                    var oldIndex = findTaskIndex(tasks, "seed" + j);
                    if (oldIndex >= 0) {
                        var old = tasks[oldIndex];
                        oldDone = isTaskDone(old);
                    }
                    keep.add({ "id" => "seed" + j, "title" => title, "note" => note, "done" => oldDone });
                }
            }
        }
        saveTasks(keep);
    }

    function hasContent(text as String) as Boolean {
        for (var i = 0; i < text.length(); i++) {
            var character = text.substring(i, i + 1);
            if (character instanceof String && !character.equals(" ") &&
                !character.equals("\t") && !character.equals("\n") &&
                !character.equals("\r")) {
                return true;
            }
        }
        return false;
    }

    function isDone(id as String) as Boolean {
        var tasks = readTasks();
        var index = findTaskIndex(tasks, id);
        if (index >= 0) {
            return isTaskDone(tasks[index]);
        }
        return false;
    }

    function setDone(id as String, done as Boolean) as Void {
        var tasks = readTasks();
        var index = findTaskIndex(tasks, id);
        if (index >= 0) {
            tasks[index]["done"] = done;
            saveTasks(tasks);
        }
    }

    function statusText(done as Boolean) as String {
        if (done) {
            return WatchUi.loadResource(Rez.Strings.Done) as String;
        }
        return WatchUi.loadResource(Rez.Strings.Todo) as String;
    }

    function buildMenu() as WatchUi.Menu2 {
        var menu = new WatchUi.Menu2({ :title => WatchUi.loadResource(Rez.Strings.AppName) as String });
        var tasks = readTasks();

        if (WatchUi has :TextPicker) {
            menu.addItem(new WatchUi.MenuItem(
                WatchUi.loadResource(Rez.Strings.AddTask) as String,
                WatchUi.loadResource(Rez.Strings.AddHint) as String,
                :add,
                {}
            ));
        }

        if (tasks.size() == 0) {
            menu.addItem(new WatchUi.MenuItem(
                WatchUi.loadResource(Rez.Strings.Empty) as String,
                WatchUi.loadResource(Rez.Strings.EmptyHint) as String,
                :empty,
                {}
            ));
        } else {
            for (var i = 0; i < tasks.size(); i++) {
                var t = tasks[i];
                var title = t["title"] as String;
                menu.addItem(new WatchUi.MenuItem(title, statusText(isTaskDone(t)), t, {}));
            }
        }

        if (hasDoneTasks(tasks)) {
            menu.addItem(new WatchUi.MenuItem(
                WatchUi.loadResource(Rez.Strings.ClearDone) as String,
                null,
                :clear,
                {}
            ));
        }
        return menu;
    }

    function hasDoneTasks(tasks as Array<Dictionary>) as Boolean {
        for (var i = 0; i < tasks.size(); i++) {
            if (isTaskDone(tasks[i])) {
                return true;
            }
        }
        return false;
    }

    function clearDone() as Void {
        var tasks = readTasks();
        var keep = [] as Array<Dictionary>;
        for (var i = 0; i < tasks.size(); i++) {
            var task = tasks[i];
            if (!isTaskDone(task)) {
                keep.add(task);
            }
        }
        saveTasks(keep);
    }

    function isTaskDone(task as Dictionary) as Boolean {
        var value = task["done"];
        return value instanceof Boolean ? value : false;
    }
}
