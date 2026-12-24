package mobile;

#if android
import sys.io.Process;
import sys.io.File;
import sys.FileSystem;

class CrashLog
{
	public static var texto:String = null;

	public static function leer():Void
	{
		try
		{
			var p = new Process("logcat", ["-d", "-b", "main,crash", "-t", "6000"]);
			var salida:String = p.stdout.readAll().toString();
			p.close();

			var lineas:Array<String> = salida.split("\n");
			var ultimo:Int = -1;
			for (i in 0...lineas.length)
				if (lineas[i].indexOf("Fatal signal") != -1 || lineas[i].indexOf("FATAL EXCEPTION") != -1)
					ultimo = i;
			if (ultimo < 0) return;

			var inicio:Int = ultimo - 22;
			if (inicio < 0) inicio = 0;
			var limpiar = ~/^\S+\s+\S+\s+\d+\s+\d+\s+/;
			var sel:Array<String> = [];
			for (i in inicio...(ultimo + 4 < lineas.length ? ultimo + 4 : lineas.length))
			{
				var l:String = limpiar.replace(lineas[i], "");
				if (l.length > 120) l = l.substr(0, 120);
				if (l.length > 0) sel.push(l);
			}
			var resultado:String = sel.join("\n");

			var archivo:String = "ultimo_crash.txt";
			var anterior:String = FileSystem.exists(archivo) ? File.getContent(archivo) : "";
			if (anterior == resultado) return;
			File.saveContent(archivo, resultado);
			texto = resultado;
		}
		catch (e:Dynamic)
		{
			trace('CrashLog: no se pudo leer logcat: $e');
		}
	}
}
#end
