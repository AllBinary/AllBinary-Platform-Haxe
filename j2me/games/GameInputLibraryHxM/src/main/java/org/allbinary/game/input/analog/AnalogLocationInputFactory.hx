// Generated Code Do Not Modify
package org.allbinary.game.input.analog;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class AnalogLocationInputFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AnalogLocationInputFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AnalogLocationInputFactory;
    private static function get_instance() : AnalogLocationInputFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AnalogLocationInputFactory
    #else
    private static final instance : AnalogLocationInputFactory = new AnalogLocationInputFactory()
    #end
    ;
    public static function getInstance() : AnalogLocationInputFactory {
        return AnalogLocationInputFactory.instance;
    }

    private final list : BasicArrayList = new BasicArrayListD();
    public function new() {
    }

    public function addPlayer(playerInputId : Int) : Void {
        var analogLocationInput : AnalogLocationInput = AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT;
        if (playerInputId < this.list.size()) {
            analogLocationInput = (cast this.list.get(playerInputId) : AnalogLocationInput);
        }
        if (analogLocationInput == AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT) {
            analogLocationInput = new AnalogLocationInput(playerInputId);
            this.list.add(analogLocationInput);
        }
    }

    public function getInstanceForPlayer(playerInputId : Int) : AnalogLocationInput {
        return (cast this.list.get(playerInputId) : AnalogLocationInput);
    }

    public function getList() : BasicArrayList {
        return this.list;
    }

}

