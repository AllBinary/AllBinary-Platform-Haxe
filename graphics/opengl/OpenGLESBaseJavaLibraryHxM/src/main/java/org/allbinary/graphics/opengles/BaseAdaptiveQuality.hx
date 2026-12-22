// Generated Code Do Not Modify
package org.allbinary.graphics.opengles;

import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;

class BaseAdaptiveQuality {
    private final QUALITY : String = " quality=";
    private final CACHED : String = " cached=";
    private final START_METHOD : String = "start";
    private final MEASURED : String = " measured=";
    private final SCENE : String = " scene=";
    private final DEMO : String = "demo";
    private final AVERAGE_MS : String = " averageMs=";
    private final TARGET_MS : String = " targetMs=";
    private final LATE_PERCENT : String = " latePercent=";
    private final STABLE : String = " stable=";
    private final NEXT_LAUNCH : String = " nextLaunch=";
    private final MEASURE_METHOD : String = "measure";
    private final sampler : FrameQuality = new FrameQuality();
    private final source : BaseRenderQualitySource;
    private final tag : String;
    private var saved : Int = 0;
    private var qualityLevelField : Int = 0;
    private var reportedStable : Bool = false;
    private var lastScene : Int = 0;
    private var pendingLegacy : Bool = false;
    public function new(source : BaseRenderQualitySource, tag : String) {
        this.source = source;
        this.tag = tag;
    }

    public function restore(saved : Int) : Void {
        this.saved = saved;
        this.qualityLevelField = (saved >= FrameQuality.LEGACY && saved <= FrameQuality.ULTRA ? saved : FrameQuality.ULTRA);
    }

    public function save(level : Int) : Void {
    }

    public function qualityLevel() : Int {
        return this.qualityLevelField;
    }

    public function legacy() : Bool {
        return this.qualityLevelField == FrameQuality.LEGACY;
    }

    public function start(maximum : Int) : Void {
        this.qualityLevelField = jre.lang.JavaMath.imin(maximum, this.qualityLevelField);
        this.sampler.reset();
        this.lastScene = FrameQuality.NONE;
        this.reportedStable = false;
        LogUtil.getInstance().putF(Std.string(new StringMaker().append(this.tag).append(this.QUALITY).append(FrameQuality.name(this.qualityLevelField)).append(this.CACHED).appendboolean(this.saved == this.qualityLevelField)), this, this.START_METHOD);
    }

    public function samplingDemo() : Bool {
        if (this.source.scene() == FrameQuality.DEMO) {
            return true;
        }
        if (this.lastScene != FrameQuality.NONE) {
            this.lastScene = FrameQuality.NONE;
            this.sampler.reset();
            this.reportedStable = false;
        }
        return false;
    }

    public function measure(now : haxe.Int64, drewScene : Bool, canRestartDemo : Bool) : Bool {
        if (this.legacy() || this.pendingLegacy) {
            return false;
        }
        final scene : Int = (drewScene ? this.source.scene() : FrameQuality.NONE);
        if (scene != this.lastScene) {
            this.lastScene = scene;
            this.reportedStable = false;
            this.sampler.reset();
        }
        if (scene != FrameQuality.DEMO) {
            return false;
        }
        final target : Int = this.source.targetMs();
        final result : Int = this.sampler.sample(now, scene, target, this.qualityLevelField);
        if (result < 0) {
            return false;
        }
        final stable : Bool = result == this.qualityLevelField;
        if (stable && this.reportedStable) {
            return false;
        }
        this.reportedStable = stable;
        this.pendingLegacy = result == FrameQuality.LEGACY && !canRestartDemo;
        LogUtil.getInstance().putF(Std.string(new StringMaker().append(this.tag).append(this.MEASURED).append(FrameQuality.name(this.qualityLevelField)).append(this.SCENE).append(this.DEMO).append(this.AVERAGE_MS).appendint(jre.lang.JavaNumber.toInt(this.sampler.averageMs())).append(this.TARGET_MS).appendint(target).append(this.LATE_PERCENT).appendint(jre.lang.JavaNumber.toInt(this.sampler.latePercent())).append(this.QUALITY).append(FrameQuality.name(result)).append(this.STABLE).appendboolean(stable).append(this.NEXT_LAUNCH).appendboolean(this.pendingLegacy)), this, this.MEASURE_METHOD);
        if (result != this.saved) {
            this.save(result);
            this.saved = result;
        }
        if (stable || this.pendingLegacy) {
            return false;
        }
        this.qualityLevelField = result;
        return true;
    }

    public static function scaledSize(size : Int, level : Int) : Int {
        if (level == FrameQuality.LOW || level == FrameQuality.MEDIUM) {
            return jre.lang.JavaMath.imax(1, Std.int(size * ((level == FrameQuality.MEDIUM ? 3 : 2)) / 4));
        }
        return size;
    }

}

