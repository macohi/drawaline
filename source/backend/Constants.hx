package backend;

import lime.utils.Assets;
import objects.ui.Popup;
import objects.Canvas;
import objects.ui.MenuBar.MenuBarItemEntry;

class Constants
{
	public static final WINDOW_TITLE_PREFIX:String = 'drawaline - ';

	public static var FONT_MUSTICAPRO(get, never):String;

	static function get_FONT_MUSTICAPRO():String
		return getFont('musticapro.otf');

	static function getFont(font:String):String
	{
		return 'assets/data/$font';
	}

	public static final CANVAS_DEFAULT_WIDTH:Int = 640;
	public static final CANVAS_DEFAULT_HEIGHT:Int = 480;

	public static function MENUBAR_MENU_FILE(canvas:Canvas, _onProjectChange:Void->Void):Array<MenuBarItemEntry>
	{
		return [
			{
				text: 'New',
				onClick: () -> ProjectHandler.newProject(canvas, _onProjectChange)
			},
			{
				text: 'Open...',
				onClick: () -> canvas.loadProject(_onProjectChange, e -> trace("open error: " + e))
			},
			{
				text: 'Save',
				onClick: () -> canvas.saveProject(_onProjectChange)
			},
			{
				text: 'Save As',
				onClick: () -> ProjectHandler.saveAs(canvas, _onProjectChange)
			},
			{
				text: 'Export PNG',
				onClick: () -> canvas.exportToPNG(() -> trace("export completed"))
			}
		];
	}

	public static function MENUBAR_MENU_EDIT(canvas:Canvas, _onProjectChange:Void->Void):Array<MenuBarItemEntry>
	{
		return [
			{
				text: 'Undo',
				onClick: () -> canvas.focusedLayer?.undoLastStroke()
			},
			{
				text: 'Redo',
				onClick: () -> trace("redo not implemented")
			},
		];
	}

	public static function MENUBAR_MENU_VIEW(canvas:Canvas, _onProjectChange:Void->Void):Array<MenuBarItemEntry>
	{
		return [
			{
				text: 'Toggle smoothing',
				onClick: () -> canvas.antialiasing = !canvas.antialiasing
			},
		];
	}

	public static function MENUBAR_MENU_HELP(canvas:Canvas, _onProjectChange:Void->Void):Array<MenuBarItemEntry>
	{
		return [
			{
				text: 'Controls',
				onClick: () -> Popup.show("Controls", Assets.getText(getMenubarFile('controls')), [
					{
						label: "OK",
						callback: () -> {}
					}
				])
			},
			{
				text: 'About',
				onClick: () -> Popup.show("About", Assets.getText(getMenubarFile('about')), [
					{
						label: "OK",
						callback: () -> {}
					}
				])
			},
		];
	}

	static function getMenubarFile(menubar:String):String
	{
		return 'assets/data/menubar/$menubar.txt';
	}

	public static final MENUBAR_TOOLS:Array<Tool> = [Tool.brush, Tool.eraser, Tool.camera_pan,];
}
