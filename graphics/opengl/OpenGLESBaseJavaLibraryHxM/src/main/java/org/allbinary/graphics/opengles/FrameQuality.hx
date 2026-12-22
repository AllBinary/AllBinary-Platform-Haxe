// Generated Code Do Not Modify
package org.allbinary.graphics.opengles;


// Sample only consecutive frames from the same driving scene. Times are monotonic milliseconds. 
class FrameQuality {
    public static final LEGACY : Int = 0;
    public static final LOW : Int = 1;
    public static final MEDIUM : Int = 2;
    public static final HIGH : Int = 3;
    public static final ULTRA : Int = 4;
    public static final NONE : Int = 0;
    public static final DEMO : Int = 1;
    public static final GAME_START : Int = 2;
    private static final NAMES : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy((["Legacy", "Low", "Medium", "High", "Ultra"] : Array<String>));
    private static final WINDOW_MS : Int = 3000;
    private static final CLOCK_TOLERANCE_MS : Int = 1;
    private static final LATE_LIMIT_PERCENT : Int = 20;
    private var scene : Int = 0;
    private var previous : haxe.Int64 = haxe.Int64.ofInt(0);
    private var readyAt : haxe.Int64 = haxe.Int64.ofInt(0);
    private var elapsed : haxe.Int64 = haxe.Int64.ofInt(0);
    private var count : Int = 0;
    private var late : Int = 0;
    private var slowWindows : Int = 0;
    private var averageMsField : Int = 0;
    private var latePercentField : Int = 0;
    public function averageMs() : Int {
        return this.averageMsField;
    }

    public function latePercent() : Int {
        return this.latePercentField;
    }

    public static function name(level : Int) : String {
        return FrameQuality.NAMES[level];
    }

    public function reset() : Void {
        this.scene = FrameQuality.NONE;
        this.slowWindows = 0;
    }

    public function sample(now : haxe.Int64, currentScene : Int, targetMs : Int, level : Int) : Int {
        final delta : haxe.Int64 = now - this.previous;
        this.previous = now;
        if (currentScene != FrameQuality.DEMO || currentScene != this.scene || delta <= 0 || delta > 500) {
            this.scene = currentScene;
            this.readyAt = now + FrameQuality.WINDOW_MS;
            this.elapsed = 0;
            this.count = 0;
            this.late = 0;
            this.slowWindows = 0;
            return -1;
        }
        if (now < this.readyAt) {
            return -1;
        }
        this.elapsed += delta;
        this.count++;
        if (delta > targetMs + FrameQuality.CLOCK_TOLERANCE_MS) {
            this.late++;
        }
        if (this.elapsed < FrameQuality.WINDOW_MS) {
            return -1;
        }
        this.averageMsField = ((jre.lang.JavaMath.ldiv((this.elapsed + haxe.Int64.ofInt(Std.int(this.count / 2))), haxe.Int64.ofInt(this.count)))).low;
        this.latePercentField = jre.lang.JavaMath.idiv(this.late * 100, this.count);
        final slow : Bool = this.latePercentField >= FrameQuality.LATE_LIMIT_PERCENT || (this.latePercentField >= 10 && this.averageMsField > targetMs + FrameQuality.CLOCK_TOLERANCE_MS);
        this.elapsed = 0;
        this.count = 0;
        this.late = 0;
        if (!slow) {
            this.slowWindows = 0;
            return level;
        }
        this.slowWindows++;
        if (this.slowWindows < 2 && this.averageMsField < Std.int(targetMs * 3 / 2)) {
            return -1;
        }
        this.slowWindows = 0;
        this.readyAt = now + 750;
        return jre.lang.JavaMath.max(FrameQuality.LEGACY, level - 1);
    }

    public function new() {
    }
}

