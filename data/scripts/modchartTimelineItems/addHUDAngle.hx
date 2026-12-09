

trace("Loaded Item Script: addHUDAngle");

function getItemTypeName() {
    return "addHUDAngle";
}
function getEventNameFromItem(item) {
    return "addHUDAngle";
}

function setupDefaultsEditor() {
    createTimelineItem("addHUDAngle", "addHUDAngle", null);
}

function setupDefaultsGame() {
    createModchartItem("addHUDAngle", "", getItemTypeName(), 0, null);
}

function updateItem(item, i) {
    var ui = timelineUIList[i];
    if (ui != null && ui.valueText != null)
        ui.valueText.text = Std.string(FlxMath.roundDecimal(item.currentValue, 2));
}
