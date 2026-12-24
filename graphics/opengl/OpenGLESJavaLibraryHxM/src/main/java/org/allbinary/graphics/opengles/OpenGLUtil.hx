// Generated Code Do Not Modify
package org.allbinary.graphics.opengles;

import javax.microedition.khronos.opengles.GL10;
import javax.microedition.lcdui.Image;
import org.allbinary.device.LoadTextures;
import org.allbinary.device.OpenGLESGraphics;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.displayable.CanvasStrings;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;
import org.allbinary.graphics.opengles.renderer.RendererStrings;
import org.allbinary.image.PreResourceImageUtil;
import org.allbinary.image.opengles.OpenGLESImage;
import org.allbinary.image.opengles.OpenGLImageCache;
import org.allbinary.image.opengles.OpenGLImageCacheFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.log.PreLogUtil;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStrings;
import org.allbinary.thread.SynchObject;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : OpenGLUtil;
    private static function get_instance() : OpenGLUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLUtil
    #else
    private static final instance : OpenGLUtil = new OpenGLUtil()
    #end
    ;
    public static function getInstance() : OpenGLUtil {
        return OpenGLUtil.instance;
    }

    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final renderStrings : RendererStrings = RendererStrings.getInstance();
    public final canvasStrings : CanvasStrings = CanvasStrings.getInstance();
    public final displayInfoSingleton : DisplayInfoSingleton = DisplayInfoSingleton.getInstance();
    private final preResourceImageUtil : PreResourceImageUtil = PreResourceImageUtil.getInstance();
    private final lockObject : SynchObject = new SynchObject();
    private final anyType : SynchObject = new SynchObject();
    private final list : BasicArrayList = new BasicArrayListD();
    public final runnableList : BasicArrayList = new BasicArrayListD();
    private var created : Bool = false;
    public function onSurfaceCreated(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            this.onSurfaceCreated_GL10(args[0]);
            return null;
        }
        if (args.length == 2) {
            this.onSurfaceCreated_GL10_LoadTextures(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: onSurfaceCreated");
    }

    public function onSurfaceCreated_GL10(gl : GL10) : Void {
        try {
            if (!this.created) {
                this.created = true;
                PreLogUtil.put(jre.lang.JavaField.text(CommonLabels.getInstance().START_LABEL) + Std.string(OpenGLCapabilities.getInstance()), this, this.renderStrings.ON_SURFACE_CREATED);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
        }
    }

    public function onSurfaceCreated_GL10_LoadTextures(gl : GL10, loadTextures : LoadTextures) : Void {
        try {
            loadTextures.load(gl);
            OpenGLLogUtil.getInstance().logError(gl);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
        }
    }

    private var surfaceCreatedAndInitialized : Bool = false;
    // throws Exception
    public function onSurfaceChanged(gl : GL10, graphics : OpenGLESGraphics) : Void {
        if (!this.surfaceCreatedAndInitialized) {
            graphics.init();
            this.surfaceCreatedAndInitialized = true;
        }
        graphics.update();
        final progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.update(graphics);
        ((cast OpenGLImageCacheFactory.getInstance() : OpenGLImageCache)).update(gl);
        this.processRunnables();
        this.set(gl);
    }

    public function addImage(image : Image) : Image {
        final encapsulateImage : Image = this.preResourceImageUtil.encapsulate(image);
        if (encapsulateImage != image) {
            {
        #if (cpp && allbinary_swt)
        var jmonitorN67866 = jre.lang.JavaMonitor.enter(this.anyType);
        untyped __cpp__('struct JScopeN67866 { ::jre::lang::JavaMonitor lock; ~JScopeN67866() { lock->leave(); } } jscopeN67866{ {0} }', jmonitorN67866);
        #end
                this.list.add(encapsulateImage);
            }
            return encapsulateImage;
        }
        return image;
    }

    public function clear() : Void {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN68014 = jre.lang.JavaMonitor.enter(this.anyType);
        untyped __cpp__('struct JScopeN68014 { ::jre::lang::JavaMonitor lock; ~JScopeN68014() { lock->leave(); } } jscopeN68014{ {0} }', jmonitorN68014);
        #end
            this.list.clear();
        }
    }

    public function addRunnable(runnable : Runnable) : Void {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN68088 = jre.lang.JavaMonitor.enter(this.lockObject);
        untyped __cpp__('struct JScopeN68088 { ::jre::lang::JavaMonitor lock; ~JScopeN68088() { lock->leave(); } } jscopeN68088{ {0} }', jmonitorN68088);
        #end
            if (!this.runnableList.contains(runnable)) {
                this.runnableList.add(runnable);
                this.displayInfoSingleton.add(this.canvasStrings.SCALED_IMAGES);
            }
        }
    }

    private function processRunnables() : Void {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN68295 = jre.lang.JavaMonitor.enter(this.lockObject);
        untyped __cpp__('struct JScopeN68295 { ::jre::lang::JavaMonitor lock; ~JScopeN68295() { lock->leave(); } } jscopeN68295{ {0} }', jmonitorN68295);
        #end
            var runnable : Runnable = null;
            final size : Int = this.runnableList.size();
            for (index in 0...size) {
                runnable = (cast this.runnableList.get(index) : Runnable);
                runnable.run();
            }
            this.runnableList.clear();
        }
    }

    // throws Exception
    private function set(gl : GL10) : Void {
        final size : Int = this.list.size();
        var image : OpenGLESImage = null;
        for (index2 in 0...size) {
            image = (cast this.list.get(index2) : OpenGLESImage);
            image.set(gl);
        }
    }

    public function new() {
    }
}

