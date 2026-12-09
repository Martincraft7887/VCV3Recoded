



var modchartSafetyDidLog = false;
var modchartSafetyDidLogSplash = false;

function prepareModchartInputs() {
	var ps:Dynamic = PlayState.instance;
	if (ps == null || ps.strumLines == null || ps.strumLines.members == null) return;

	var lines = ps.strumLines.members;
	var camera = ps.camHUD;
	var reindexed = 0;
	var cameraFixes = 0;
	var hiddenLines = [];

	for (i in 0...lines.length) {
		var line:Dynamic = lines[i];
		if (line == null) continue;

		
		
		if (line.ID != i) {
			line.ID = i;
			reindexed++;
		}
		if (!modchartSafetyDidLog)
			trace('[ModchartSafety] line=' + i + ' id=' + line.ID + ' visible=' + line.visible + ' keys=' + (line.members == null ? -1 : line.members.length));
		if (!line.visible) hiddenLines.push(i);

		if ((line.cameras == null || line.cameras.length == 0) && camera != null) {
			line.cameras = [camera];
			cameraFixes++;
		}

		if (line.members != null) for (sprite in line.members) {
			if (sprite != null && (sprite.cameras == null || sprite.cameras.length == 0) && line.cameras != null) {
				sprite.cameras = line.cameras;
				cameraFixes++;
			}
		}
		if (line.notes != null) line.notes.forEachAlive(function(note:Dynamic) {
			if (note != null && (note.cameras == null || note.cameras.length == 0)) {
				var noteCameras:Dynamic = note.__strumCameras;
				if (noteCameras == null || noteCameras.length == 0) noteCameras = line.cameras;
				if (noteCameras != null && noteCameras.length > 0) {
					note.cameras = noteCameras;
					cameraFixes++;
				}
			}
		});
	}

	
	
	
	
	var skippedSplashes = 0;
	var splashHandler:Dynamic = ps.splashHandler;
	if (splashHandler != null && splashHandler.grpMap != null) {
		for (group in splashHandler.grpMap) {
			if (group == null) continue;
			group.forEachAlive(function(splash:Dynamic) {
				if (splash == null || splash.strum == null || splash.strum.strumLine == null) return;
				var line:Dynamic = splash.strum.strumLine;
				var id:Int = line.ID;
				if (id < 0 || id >= lines.length || lines[id] == null || !lines[id].visible) {
					splash.active = false;
					splash.visible = false;
					skippedSplashes++;
				} else if ((splash.cameras == null || splash.cameras.length == 0) && splash.strum.cameras != null) {
					splash.cameras = splash.strum.cameras;
					cameraFixes++;
				}
			});
		}
	}

	if (!modchartSafetyDidLog) {
		modchartSafetyDidLog = true;
		trace('[ModchartSafety] preflight lines=' + lines.length + ' hidden=' + hiddenLines.join(',') + ' reindexed=' + reindexed + ' cameraFixes=' + cameraFixes);
	}
	if (skippedSplashes > 0 && !modchartSafetyDidLogSplash) {
		modchartSafetyDidLogSplash = true;
		trace('[ModchartSafety] deactivated splashes on hidden/invalid lines=' + skippedSplashes);
	}
}

function postCreate() {
	prepareModchartInputs();
}



function postUpdate(elapsed:Float) {
	prepareModchartInputs();
}
