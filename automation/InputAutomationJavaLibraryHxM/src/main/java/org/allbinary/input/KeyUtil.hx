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
package org.allbinary.input;

import jre.awt.event.KeyEvent;

class KeyUtil {
    public function new() {
    }

    public static function isNormallyDisplayed(keyCode : Int) : Bool {
        { final jcaseValue = keyCode; var jcaseIndex = -1;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_SPACE)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_COMMA)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_MINUS)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_PERIOD)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_SLASH)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_0)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_1)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_2)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_3)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_4)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_5)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_6)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_7)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_8)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_9)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_SEMICOLON)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_EQUALS)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_A)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_B)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_C)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_D)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_E)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_F)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_G)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_H)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_I)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_J)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_K)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_L)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_M)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_N)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_O)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_P)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_Q)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_R)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_S)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_T)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_U)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_V)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_W)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_X)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_Y)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_Z)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_OPEN_BRACKET)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_BACK_SLASH)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_CLOSE_BRACKET)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_NUMPAD0)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_NUMPAD1)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_NUMPAD2)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_NUMPAD3)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_NUMPAD4)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_NUMPAD5)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_NUMPAD6)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_NUMPAD7)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_NUMPAD8)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_NUMPAD9)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_MULTIPLY)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_ADD)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_SEPARATER)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_SUBTRACT)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_DECIMAL)) jcaseIndex = 0;
        if (jcaseIndex == -1 && (jcaseValue == KeyEvent.VK_DIVIDE)) jcaseIndex = 0;
        switch (jcaseIndex) {
            case 0:
                return true;
            default:
                return false;
        } }
    }

}

