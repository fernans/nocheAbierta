package nocheAbierta {
	import flash.display.*;
	import flash.media.*;
	import flash.events.*;
	import flash.system.*;
	import flash.display.StageDisplayState;
	import flash.ui.Keyboard;
	
	public class main extends MovieClip {
		var m:mural;
		var fullscreen:Boolean=true;
		
		function main() {
			ssCore.init();
			ssDefaults.synchronousCommands=false;
			addEventListener(Event.ADDED_TO_STAGE,onAddedToStage);
		}
		
		function onAddedToStage(evt:Event) {
			stage.scaleMode=flash.display.StageScaleMode.SHOW_ALL;
			stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onmyKeyDown);

			m=new mural();
			stage.addChild(m);
			trace("stage: "+stage.stageWidth+" x "+stage.stageHeight);
			m.x=stage.stageWidth/2;
			m.y=0;
			//m.scaleX=m.scaleY=0.25;
			loader.setMural(m);
			//m.loadImage("images/image1.png");
			
			contador.text=m.count.toString();
			imprimir.gotoAndStop("verde");
			
			//for (var i:uint=1; i<=Camera.names.length; i++) trace(Camera.names[0]);
			
			var c1:Camera=Camera.getCamera("0");
			if (c1!=null) {
				c1.setMode(640,480,30);
				cam1.attachCamera(c1);
				boton1.init(m,cam1,"camara 1");
			}
			
			var c2:Camera=Camera.getCamera("1");
			if (c2!=null) {
				c2.setMode(640,480,30);
				cam2.attachCamera(c2);
				boton2.init(m,cam2,"camara 2");
			}
			
			
			maximizar.addEventListener(MouseEvent.CLICK,this.onMaximizarClick);
			imprimir.addEventListener(MouseEvent.CLICK, this.onImprimirClick);
		}
		
		function onMaximizarClick(evg:MouseEvent) {
			if (fullscreen) {
				fscommand("fullscreen","false");
				ssCore.App.setKioskMode({flag:false});
				ssCore.Win.restore();
				fullscreen=false;
			} else {
				fscommand("fullscreen","true");
				ssCore.App.setKioskMode({flag:true});
				ssCore.Win.maximize();
				fullscreen = true;
			}
			//stage.scaleMode = StageScaleMode.SHOW_ALL;
			//if (stage.displayState!=StageDisplayState.FULL_SCREEN_INTERACTIVE) 
			//stage.displayState = StageDisplayState.FULL_SCREEN_INTERACTIVE;
			//else stage.displayState = StageDisplayState.NORMAL;
		}
		
		function onImprimirClick(evt:MouseEvent) {
			if (m.imprimir) {
				m.imprimir=false;
				imprimir.gotoAndStop("rojo");
			} else {
				m.imprimir=true;
				imprimir.gotoAndStop("verde");
			}
		}
		
		function onmyKeyDown(evt:KeyboardEvent) {
			if (stage!=null) {
				if (evt.keyCode==Keyboard.RIGHT) boton(boton2).onMouseDown(null);
				if (evt.keyCode==Keyboard.LEFT) boton(boton1).onMouseDown(null);
				trace("update contador");
				contador.text=m.count.toString();
			}
		}
	}
}
