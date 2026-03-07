package objects;

import sys.io.File;
import lime.utils.Assets;
import flixel.group.FlxSpriteContainer.FlxTypedSpriteContainer;

using StringTools;

class ColorPalette extends FlxTypedSpriteContainer<FlxSprite> {
	public var paletteList:Array<String> = [];

	public var palette:String = 'default';

	override public function new(palette:String = 'default', ?x:Float, ?y:Float) {
		super(x, y);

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
		File.saveContent('debug/paletteList.txt', paletteList.toString());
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

			var paletteObject:FlxSprite = new FlxSprite().makeGraphic(PALETTE_OBJECT_SIZE, PALETTE_OBJECT_SIZE, FlxColor.fromString(color));

			paletteObject.setPosition(PALETTE_OBJECT_SIZE * Math.floor(i % PALETTE_ROW_AMOUNT),
				PALETTE_OBJECT_SIZE * Math.floor((i / PALETTE_ROW_AMOUNT) % PALETTE_ROW_AMOUNT));

			add(paletteObject);
		}
	}
}
