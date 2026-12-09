import funkin.editors.ui.UIText;
import funkin.editors.ui.UIDropDown;

trace("Loaded Event Script: TYPE");

var DEFAULT_ANGLE_EASE = "linear";

function getAngleEaseFunc(easeName:String):Float->Float {
    return CoolUtil.flxeaseFromString(easeName, "");
}

function getAngleEaseName(node) {
    return node.exists("ease") && node.get("ease") != "" ? node.get("ease") : DEFAULT_ANGLE_EASE;
}

function createEventGame(typeID, node, itemIndex) {
    var easeName = getAngleEaseName(node);
    return {
        "type": typeID,
        "step": Std.parseFloat(node.get("step")),
        "itemIndex": itemIndex,
        "startValue": node.exists("startValue") ? Std.parseFloat(node.get("startValue")) : 0,
        "value": Std.parseFloat(node.get("value")),
        "time": node.exists("time") ? Std.parseFloat(node.get("time")) : 4,
        "ease": getAngleEaseFunc(easeName)
    };
}

function getItemNameFromXML(node) {
    return "addCameraAngle";
}

function updateEventGame(currentStep, e) {
    var camera = camGame;
    if (e.time > 0 && currentStep < e.step + e.time) {
        var progress = (currentStep - e.step) / e.time;
        camera.angle = FlxMath.lerp(e.startValue, e.value, e.ease(progress));
        return false;
    }
    camera.angle = e.value;
    return true;
}

function createEventEditor(name, step, item) {
    return {
        "type": "addCameraAngle",
        "step": step,
        "startValue": camGame.angle,
        "value": 0,
        "time": 4,
        "ease": DEFAULT_ANGLE_EASE
    };
}

function updateEventEditor(currentStep, e, item) {
    var camera = camGame;
    if (currentStep < e.step) {
        camera.angle = e.startValue;
        item.currentValue = camera.angle;
        return;
    }
    var easeFunc = getAngleEaseFunc(e.ease);
    if (e.time > 0 && currentStep < e.step + e.time) {
        var progress = (currentStep - e.step) / e.time;
        camera.angle = FlxMath.lerp(e.startValue, e.value, easeFunc(progress));
    } else {
        camera.angle = e.value;
    }
    item.currentValue = camera.angle;
}

function copyEventEditor(e) {
    return {
        "type": e.type,
        "step": e.step,
        "startValue": e.startValue,
        "value": e.value,
        "time": e.time,
        "ease": e.ease
    };
}

function eventFromXMLEditor(node) {
    return {
        "type": node.get("type"),
        "step": Std.parseFloat(node.get("step")),
        "startValue": node.exists("startValue") ? Std.parseFloat(node.get("startValue")) : 0,
        "value": Std.parseFloat(node.get("value")),
        "time": node.exists("time") ? Std.parseFloat(node.get("time")) : 4,
        "ease": getAngleEaseName(node)
    };
}

function eventToXMLEditor(node, e) {
    node.set("startValue", e.startValue);
    node.set("value", e.value);
    node.set("time", e.time);
    node.set("ease", e.ease);
}

function getItemName(e) {
    return "addCameraAngle";
}

function getDisplayName(e) {
    return "Tween Camera Angle";
}

function getEventWindowWidth() {
    return 960;
}

function getEventWindowHeight() {
    return 420;
}

function setupEventWindow(event, propertyMap, windowData) {
    windowData.state.add(new UIText(windowData.curX, windowData.curY, 0, getDisplayName(event), 24));
    windowData.curY += 28 + 50;

    var temp = windowData.curY;
    windowData.curX += 115;
    windowData.curY -= 50;
    windowData.createEaseBoxes();
    windowData.curY += 50;

    windowData.addStepper("startValue", "Start Value", event.startValue);

    windowData.curY = temp;
    windowData.curX += 600;
    windowData.addStepper("value", "End Value", event.value);

    windowData.curY += 100;
    var easeIndex = easeList.indexOf(event.ease);
    if (easeIndex < 0) easeIndex = easeList.indexOf(DEFAULT_ANGLE_EASE);
    var dropdown = new UIDropDown(windowData.windowSpr.x + (windowData.windowSpr.bWidth / 2) - 150, windowData.curY, 320, 32, easeList, easeIndex);
    propertyMap.set("ease", dropdown);
    var changeEaseFunc = windowData.changeEaseFunc;
    dropdown.onChange = function(index) {
        changeEaseFunc(CoolUtil.flxeaseFromString(easeList[index], ""));
    };
    windowData.state.add(dropdown);

    windowData.curY -= 28;
    windowData.addStepper("time", "Tween Length (steps)", event.time, 1, 4);
}

function saveEventWindow(event, propertyMap) {
    for (name in ["startValue", "value", "time"]) {
        var stepper = propertyMap.get(name);
        stepper.__onChange(stepper.label.text);
    }
    event.startValue = propertyMap.get("startValue").value;
    event.value = propertyMap.get("value").value;
    event.ease = easeList[propertyMap.get("ease").index];
    event.time = propertyMap.get("time").value;
}
