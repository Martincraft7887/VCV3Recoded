

trace("Loaded Item Script: addCameraAngle");

function getItemTypeName() {
    return "addCameraAngle";
}
function getEventNameFromItem(item) {
    return "addCameraAngle";
}

function setupDefaultsEditor() {
    createTimelineItem("addCameraAngle", "addCameraAngle", null);
}

function setupDefaultsGame() {
    createModchartItem("addCameraAngle", "", getItemTypeName(), 0, null);
}

function updateItem(item, i) {
    var ui = timelineUIList[i];
    if (ui != null && ui.valueText != null)
        ui.valueText.text = Std.string(FlxMath.roundDecimal(item.currentValue, 2));
}
