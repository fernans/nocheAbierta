package nocheAbierta {
	import flash.display.*;
	import flash.events.*;
	import flash.net.URLRequest;
	
	public class mural extends MovieClip {
		public var ready:Boolean;
		public var count:Number;
		public var imprimir:Boolean=true;
		
		private var l:Loader;
		private var image:BitmapData;
		private var canvas:BitmapData;
		
		public function mural() {
			ready=false;
			count=0;
			l=new Loader();
			l.contentLoaderInfo.addEventListener(Event.COMPLETE, imageLoaded);
			l.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR, imageError);
		}
		
		public function loadImage(url:String) {
			ready=false;
			count=0;
			trace("loadImage: "+url);
			if (image!=null) image.dispose();
			l.load(new URLRequest(url));
			while (this.numChildren>0) removeChildAt(0);
		}
		
		public function imageError(evt:Event):void {
			// just nothig
		}
		
		private function imageLoaded(evt:Event):void {
			ready=true;
			var b:Bitmap=Bitmap(l.content);
			image=b.bitmapData;
			if (canvas!=null) canvas.dispose();
			canvas=new BitmapData(b.width,b.height,true,0x00FFFFFF);
		}
		
		public function lanzarSilueta(bd:BitmapData, max:Number, min:Number) {
			if (!ready) return;
			
			// buscar un sitio libre
			var intentos,intentosB:Number;
			var px,py,r:Number;
			var encontrado:Boolean;
			encontrado=false; intentos=0;	intentosB=0; 
			// 60-30 //del 1 al 20... scale=80%-30%
			// 40-30  // del 21 al 50.. scale=50%-30%
			// del 51 al 100... scale=30%-10%
			r=(0.3+Math.random()*0.3);	// escala inicial
			do {
				px=Math.random()*image.width; py=Math.random()*image.height;
				intentosB++;
				if (esLibreImagen(px,py)) {
					intentos++;
					if (intentos>20 && intentos<=50) r=(0.3+Math.random()*0.1);
					if (intentos>50) r=(0.1+Math.random()*0.2);
					if (esLibreCanvas(px,py,r*bd.width/16) || intentos>100) {
						encontrado=true;
						if (intentos>100) r=0.3+Math.random()*0.1;
					}
				}
			} while (!encontrado);
			trace("encontrado x="+px+" y="+py+" r="+r+" ("+intentos+") ("+intentosB+")");
			
			//silueta a lanzar
			var s:silueta = new silueta(); 
			s.targetcolor=getColor(px,py); //cambiar color de silueta
			s.alphamax=max; s.alphamin=min;
			s.setImage(bd);	// pegar el bitmap
			//posicionar silueta en el sitio elegido
			// inicial = en el centro del canvas a tamaño 200% (640x2 = para que ocupe los 1280)
			s.scaleX=s.scaleY=2;
			s.x=image.width/2;s.y=image.height/2;
			// target = en el punto encontrado, con escala segun intentos
			s.targetscale=r;
			s.targetx=px;
			s.targety=py;
			
			// agregar silueta a canvas
			addChild(s);
			count++;
		}
		
		private function esLibreCanvas(px:Number, py:Number, r:Number):Boolean {
			// comprobar en imagen mural (silueteada), si el alpha esta libre
			canvas.draw(this);
			var pixelValue,alphaValue:uint;
			var step:Number;
			pixelValue = canvas.getPixel32(px,py);
			alphaValue = pixelValue >> 24 & 0xFF;
			if (alphaValue>192) return false; //ocupado (alfa muy alto)
	
			// comprobar area (r)
			pixelValue = canvas.getPixel32(px-r,py);
			alphaValue = pixelValue >> 24 & 0xFF;
			if (alphaValue>192) return false; //ocupado (alfa muy alto)
			pixelValue = canvas.getPixel32(px+r,py);
			alphaValue = pixelValue >> 24 & 0xFF;
			if (alphaValue>192) return false; //ocupado (alfa muy alto)
			pixelValue = canvas.getPixel32(px,py-r);
			alphaValue = pixelValue >> 24 & 0xFF;
			if (alphaValue>192) return false; //ocupado (alfa muy alto)
			pixelValue = canvas.getPixel32(px,py+r);
			alphaValue = pixelValue >> 24 & 0xFF;
			if (alphaValue>192) return false; //ocupado (alfa muy alto)

			return true;
		}
		
		private function esLibreImagen(px,py:Number):Boolean {
			// comprobar en imagen cargada, si el alpha es dibujable
			var pixelValue:uint = image.getPixel32(px,py);
			var alphaValue:uint = pixelValue >> 24 & 0xFF;
			if (alphaValue<64) return false; //no dibujabe (alfa muy bajo)
			else return true;
		}
		
		private function getColor(px:Number, py:Number):uint {
			var pixelValue:uint = image.getPixel(px,py);
			return pixelValue;
			//var red:uint = pixelValue >> 16 & 0xFF;
			//var green:uint = pixelValue >> 8 & 0xFF;
			//var blue:uint = pixelValue & 0xFF;
		}

	}
}