/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package org.allbinary.business.user.commerce.money;

import org.allbinary.logic.io.path.AbPathData;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.string.CommonPhoneStrings;

class Money {
    private var units : Null<haxe.Int64>;
    private var DEFAULT_CURRENCY : String = "USD";
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(Money);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Money" : (args[0] == null || Std.isOfType(args[0], Money)))) {
            final money : Money = args[0];
            this._newMoney0(money);
        }
        else if (args.length == 0) {
            this._newMoney1();
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "String" : (args[0] == null || Std.isOfType(args[0], String)))) {
            final usDollarStr : String = args[0];
            this._newMoney2(usDollarStr);
        }
        else if (args.length == 1) {
            final units : haxe.Int64 = args[0];
            this._newMoney3(units);
        }
    }

    private function _newMoney0(money : Money) : Void {
        this.units = money.getUnits();
    }

    private function _newMoney1() : Void {
        this.units = 0;
    }

    private function _newMoney2(usDollarStr : String) : Void {
        if (usDollarStr != null && StringValidationUtil.getInstance().isNumber(usDollarStr)) {
            this.units = convertUsdToUnits(usDollarStr);
        }
    }

    private function _newMoney3(units : haxe.Int64) : Void {
        this.units = units;
    }

    public function isValid() : Bool {
        if (this.units != null && jre.lang.JavaNumber.toInt64(this.units) > 0 && jre.lang.JavaNumber.toInt64(this.units) < Long.MAX_VALUE) {
            return true;
        } else {
            return false;
        }
    }

    public function add(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], Money))) {
            this.add_Money(args[0]);
            return null;
        }
        if (args.length == 1) {
            this.add_String(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: add");
    }

    public function add_Money(moreMoney : Money) : Void {
        this.add(Std.string(moreMoney));
    }

    public function add_String(usDollarStr : String) : Void {
        this.units = jre.lang.JavaNumber.toInt64(this.units) + convertUsdToUnits(usDollarStr);
    }

    public function subtract(usDollarStr : String) : Void {
        this.units = jre.lang.JavaNumber.toInt64(this.units) - convertUsdToUnits(usDollarStr);
    }

    public function multiply(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], Float))) {
            this.multiply_Float(args[0]);
            return null;
        }
        if (args.length == 1) {
            this.multiply_int(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: multiply");
    }

    public function multiply_Float(multiplier : Null<Float>) : Void {
        this.units = jre.lang.JavaObject.longValue(jre.lang.JavaNumber.toInt64(this.units) * jre.lang.JavaNumber.toFloat(multiplier));
    }

    public function multiply_int(multiplier : Int) : Void {
        this.units = jre.lang.JavaNumber.toInt64(this.units) * multiplier;
    }

    private function convertUnitsTo(currency : String) : String {
        final stringBuffer : StringMaker = new StringMaker();
        if (Reflect.compare(currency, this.DEFAULT_CURRENCY) == 0) {
            var dollar : haxe.Int64 = jre.lang.JavaNumber.divide(jre.lang.JavaNumber.toInt64(this.units), 100);
            var cents : haxe.Int64 = jre.lang.JavaNumber.toInt64(this.units) - (dollar * 100);
            stringBuffer.append(Std.string(dollar));
            stringBuffer.append(AbPathData.getInstance().EXTENSION_SEP);
            if (cents < 10) {
                stringBuffer.append(CommonPhoneStrings.getInstance().ZERO);
            }
            stringBuffer.append(Std.string(cents));
        }
        return Std.string(stringBuffer);
    }

    private function convertUsdToUnits(usDollarStr : String) : haxe.Int64 {
        var localUnit : haxe.Int64 = 0;
        var index : Int = usDollarStr.indexOf(jre.lang.JavaString.text(AbPathData.getInstance().EXTENSION_SEP));
        final stringUtil : StringUtil = StringUtil.getInstance();
        var dollarStr : String = stringUtil.EMPTY_STRING;
        var centsStr : String = stringUtil.EMPTY_STRING;
        if (index < 1) {
            dollarStr = usDollarStr;
            centsStr = "00";
        } else {
            dollarStr = jre.lang.JavaString.fromAny(usDollarStr.substring(0, index));
            centsStr = jre.lang.JavaString.fromAny(usDollarStr.substring(index + 1));
        }
        localUnit = jre.lang.JavaObject.longValue(jre.lang.JavaObject.longValue(dollarStr) * 100);
        localUnit += jre.lang.JavaObject.longValue(centsStr);
        return localUnit;
    }

    public function getUnits() : haxe.Int64 {
        return jre.lang.JavaNumber.toInt64(this.units);
    }

    public function getUnitsLong() : Null<haxe.Int64> {
        return this.units;
    }

    public function toString() : String {
        return convertUnitsTo(this.DEFAULT_CURRENCY);
    }

}

