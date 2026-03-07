package objects;

import lime.utils.Assets;
import flixel.group.FlxSpriteContainer.FlxTypedSpriteContainer;

using StringTools;

class ColorPalette extends FlxTypedSpriteContainer<PaletteObject> {
	public var paletteList:Array<String> = [];

	public var palette:String = 'default';

	public var onPOClicked:FlxColor -> Void = null;

	override public function new(onPOClicked:(FlxColor -> Void), palette:String = 'default', ?x:Float, ?y:Float) {
		super(x, y);

		this.onPOClicked = onPOClicked;

		loadPalette(palette);
	}

	public function loadPalette(palette:String) {
		if (!Assets.exists('assets/data/palettes/$palette.txt')) {
			loadPalette('default');
			return;
		}

		this.palette = palette;

		var paletteFile:String = Assets.getText('assets/data/palettes/$palette.txt');

		trace('loading palette: $palette');

		for (thing in paletteFile.split('\n')) {
			final trimmedThing = thing.trim().replace('﻿', '');

			if (trimmedThing.length == 0 || trimmedThing == null)
				continue;

			if (trimmedThing.startsWith('0x'))
				paletteList.push(trimmedThing);
			else
				paletteList.push('0x' + trimmedThing.replace('#', ''));
		}

		#if debug
		sys.io.File.saveContent('debug/paletteList.txt', paletteList.toString());
		#end

		reload();
	}

	public static final PALETTE_OBJECT_SIZE:Int = 16;
	public static final PALETTE_ROW_AMOUNT:Int = 16;

	public function reload() {
		clear();

		trace('Reloading palette ($palette) objects: $paletteList');
		for (i => color in paletteList) {
			if (FlxColor.fromString(color).alphaFloat < 1)
				continue;

			var paletteObject:PaletteObject = new PaletteObject(FlxColor.fromString(color), PALETTE_OBJECT_SIZE, PALETTE_OBJECT_SIZE);

			paletteObject.setPosition(PALETTE_OBJECT_SIZE * Math.floor(i % PALETTE_ROW_AMOUNT),
				PALETTE_OBJECT_SIZE * Math.floor((i / PALETTE_ROW_AMOUNT) % PALETTE_ROW_AMOUNT));

			if (onPOClicked != null)
				paletteObject.onClicked.add(function() {
                    onPOClicked(paletteObject.graphicColor);
				});

			add(paletteObject);
		}
	}
}
