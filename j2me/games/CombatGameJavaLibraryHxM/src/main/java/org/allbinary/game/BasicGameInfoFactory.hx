// Generated Code Do Not Modify
package org.allbinary.game;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasicGameInfoFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new BasicGameInfoFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : BasicGameInfoFactory;
    private static function get_SINGLETON() : BasicGameInfoFactory { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : BasicGameInfoFactory
    #else
    private static final SINGLETON : BasicGameInfoFactory = new BasicGameInfoFactory()
    #end
    ;
    public static function getInstance() : BasicGameInfoFactory {
        return BasicGameInfoFactory.SINGLETON;
    }

    public var currentReleaseIndex : Int = 0;
    public var currentDestroyIndex : Int = 0;
    public var total : Int = 0;
    public function new() {
    }

    public function init(total : Int) : Void {
        this.currentReleaseIndex = 0;
        this.currentDestroyIndex = 0;
        this.total = total;
    }

    public function isPeaked() : Bool {
        if (this.currentDestroyIndex >= this.total) {
            return true;
        } else {
            return false;
        }
    }

    public function howManyLeft() : Int {
        return this.total - this.currentDestroyIndex;
    }

}

