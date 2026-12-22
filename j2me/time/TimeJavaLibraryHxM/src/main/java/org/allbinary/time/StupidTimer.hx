// Generated Code Do Not Modify
package org.allbinary.time;

import org.allbinary.logic.NullUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.log.PreLogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.util.visitor.Visitor;
import org.allbinary.string.CommonStrings;
import org.allbinary.thread.ThreadObjectUtil;

class StupidTimer {
    public final logUtil : LogUtil = LogUtil.getInstance();
    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    public final nullUtil : NullUtil = NullUtil.getInstance();
    private final threadObjectUtil : ThreadObjectUtil = ThreadObjectUtil.getInstance();
    private function visitBool(visitorInterface : Visitor) : Bool {
        final result : Null<Bool> = (cast visitorInterface.visit(this.nullUtil.NULL_OBJECT) : Null<Bool>);
        final result2 : Bool = result;
        return result2;
    }

    // throws Exception
    public function visit(visitorInterface : Visitor, timeDelayHelper : TimeDelayHelper) : Void {
        var tookTooLong : Bool = false;
        final WAITING_FOR : String = "Waiting for: ";
        PreLogUtil.put(Std.string(new StringMaker().append(WAITING_FOR).append(StringUtil.getInstance().toString(visitorInterface))), this, this.commonStrings.VISIT);
        var index : Int = 0;
        while (this.visitBool(visitorInterface)) {
            if (index % 10 == 0) {
                PreLogUtil.put(Std.string(new StringMaker().append(WAITING_FOR).appendint(index)), this, this.commonStrings.VISIT);
            }
            index++;
            {
        #if (cpp && allbinary_swt)
        var jmonitorN66608 = jre.lang.JavaMonitor.enter(this);
        untyped __cpp__('struct JScopeN66608 { ::jre::lang::JavaMonitor lock; ~JScopeN66608() { lock->leave(); } } jscopeN66608{ {0} }', jmonitorN66608);
        #end
                this.threadObjectUtil.waitObjectFor(this, 1800);
            }
            if (timeDelayHelper.isTimeTNT()) {
                tookTooLong = true;
                break;
            }
        }
        if (tookTooLong) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.VISIT, new jre.lang.JavaException(Std.string(new StringMaker().append("Took Too Long: ").append(StringUtil.getInstance().toString(visitorInterface)))));
        } else {
            PreLogUtil.put(Std.string(timeDelayHelper), this, this.commonStrings.VISIT);
        }
    }

    // throws Exception
    public function stopWaiting() : Void {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN67072 = jre.lang.JavaMonitor.enter(this);
        untyped __cpp__('struct JScopeN67072 { ::jre::lang::JavaMonitor lock; ~JScopeN67072() { lock->leave(); } } jscopeN67072{ {0} }', jmonitorN67072);
        #end
            this.threadObjectUtil.notifyObject(this);
        }
    }

    public function new() {
    }
}

