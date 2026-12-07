// Generated Code Do Not Modify
package org.allbinary.business.advertisement;

import org.allbinary.game.GameAdState;
import org.allbinary.logic.system.SoftwareInformation;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameAdStateFactory implements GameAdStateFactoryInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GameAdStateFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GameAdStateFactory;
    private static function get_instance() : GameAdStateFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GameAdStateFactory
    #else
    private static final instance : GameAdStateFactory = new GameAdStateFactory()
    #end
    ;
    public static function getInstance() : GameAdStateFactory {
        return GameAdStateFactory.instance;
    }

    private final gameAdStateArray : haxe.ds.Vector<GameAdState> = haxe.ds.Vector.fromArrayCopy(([new GameAdState(new AppNameLicensingAdConfiguration())] : Array<GameAdState>));
    private var gameAdState : GameAdState;
    public function getCurrentInstance() : GameAdState {
        return this.gameAdState;
    }

    // throws Exception
    public function getInstanceForApp(softwareInformation : SoftwareInformation) : GameAdStateBase {
        this.gameAdState = this.gameAdStateArray[0];
        return this.gameAdStateArray[0];
    }

    public function isEnabled() : Bool {
        return false;
    }

    public function new() {
        this.gameAdState = this.gameAdStateArray[0];
    }
}

