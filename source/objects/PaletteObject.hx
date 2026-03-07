package objects;

import flixel.util.FlxSignal;

class PaletteObject extends FlxSprite {
	public var onClicked:FlxSignal = new FlxSignal();

    public var graphicColor:FlxColor = FlxColor.BLACK;

	override public function new(color:FlxColor, w:Int = 16, h:Int = 16, ?x:Float, ?y:Float) {
		super(x, y);

        graphicColor = color;
		makeGraphic(w, h, color);
	}

	override function update(elapsed:Float) {
		super.update(elapsed);

		if (FlxG.mouse.overlaps(this) && FlxG.mouse.justReleased)
			onClicked.dispatch();
	}
}
