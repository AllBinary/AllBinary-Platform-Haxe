// Generated Code Do Not Modify
package javax.microedition.lcdui;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullCommandListener implements CommandListener {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_COMMAND_LISTENER = new NullCommandListener();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_COMMAND_LISTENER : NullCommandListener;
    private static function get_NULL_COMMAND_LISTENER() : NullCommandListener { ensureJavaStaticFields(); return jvalue_NULL_COMMAND_LISTENER; }
    public static var NULL_COMMAND_LISTENER(get, never) : NullCommandListener
    #else
    public static final NULL_COMMAND_LISTENER : NullCommandListener = new NullCommandListener()
    #end
    ;
    public function commandAction(c : Command, d : Displayable) : Void {
    }

    public function new() {
    }
}

