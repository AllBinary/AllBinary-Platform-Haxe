/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
package org.allbinary.game.input;

import jre.awt.event.KeyEvent;
//import jsinterop.annotations.JsType;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ABKeyEventWrapper {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ABKeyEventWrapper();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ABKeyEventWrapper;
    private static function get_instance() : ABKeyEventWrapper { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ABKeyEventWrapper
    #else
    private static final instance : ABKeyEventWrapper = new ABKeyEventWrapper()
    #end
    ;
    public static function getInstance() : ABKeyEventWrapper {
        return ABKeyEventWrapper.instance;
    }

    public final VK_ENTER : Int = KeyEvent.VK_ENTER;
    public final VK_BACK_SPACE : Int = KeyEvent.VK_BACK_SPACE;
    public final VK_TAB : Int = KeyEvent.VK_TAB;
    public final VK_CANCEL : Int = KeyEvent.VK_CANCEL;
    public final VK_CLEAR : Int = KeyEvent.VK_CLEAR;
    public final VK_SHIFT : Int = KeyEvent.VK_SHIFT;
    public final VK_CONTROL : Int = KeyEvent.VK_CONTROL;
    public final VK_ALT : Int = KeyEvent.VK_ALT;
    public final VK_PAUSE : Int = KeyEvent.VK_PAUSE;
    public final VK_CAPS_LOCK : Int = KeyEvent.VK_CAPS_LOCK;
    public final VK_ESCAPE : Int = KeyEvent.VK_ESCAPE;
    public final VK_SPACE : Int = KeyEvent.VK_SPACE;
    public final VK_PAGE_UP : Int = KeyEvent.VK_PAGE_UP;
    public final VK_PAGE_DOWN : Int = KeyEvent.VK_PAGE_DOWN;
    public final VK_END : Int = KeyEvent.VK_END;
    public final VK_HOME : Int = KeyEvent.VK_HOME;
    public final VK_LEFT : Int = KeyEvent.VK_LEFT;
    public final VK_UP : Int = KeyEvent.VK_UP;
    public final VK_RIGHT : Int = KeyEvent.VK_RIGHT;
    public final VK_DOWN : Int = KeyEvent.VK_DOWN;
    public final VK_COMMA : Int = KeyEvent.VK_COMMA;
    public final VK_MINUS : Int = KeyEvent.VK_MINUS;
    public final VK_PERIOD : Int = KeyEvent.VK_PERIOD;
    public final VK_SLASH : Int = KeyEvent.VK_SLASH;
    public final VK_0 : Int = KeyEvent.VK_0;
    public final VK_1 : Int = KeyEvent.VK_1;
    public final VK_2 : Int = KeyEvent.VK_2;
    public final VK_3 : Int = KeyEvent.VK_3;
    public final VK_4 : Int = KeyEvent.VK_4;
    public final VK_5 : Int = KeyEvent.VK_5;
    public final VK_6 : Int = KeyEvent.VK_6;
    public final VK_7 : Int = KeyEvent.VK_7;
    public final VK_8 : Int = KeyEvent.VK_8;
    public final VK_9 : Int = KeyEvent.VK_9;
    public final VK_SEMICOLON : Int = KeyEvent.VK_SEMICOLON;
    public final VK_EQUALS : Int = KeyEvent.VK_EQUALS;
    public final VK_A : Int = KeyEvent.VK_A;
    public final VK_B : Int = KeyEvent.VK_B;
    public final VK_C : Int = KeyEvent.VK_C;
    public final VK_D : Int = KeyEvent.VK_D;
    public final VK_E : Int = KeyEvent.VK_E;
    public final VK_F : Int = KeyEvent.VK_F;
    public final VK_G : Int = KeyEvent.VK_G;
    public final VK_H : Int = KeyEvent.VK_H;
    public final VK_I : Int = KeyEvent.VK_I;
    public final VK_J : Int = KeyEvent.VK_J;
    public final VK_K : Int = KeyEvent.VK_K;
    public final VK_L : Int = KeyEvent.VK_L;
    public final VK_M : Int = KeyEvent.VK_M;
    public final VK_N : Int = KeyEvent.VK_N;
    public final VK_O : Int = KeyEvent.VK_O;
    public final VK_P : Int = KeyEvent.VK_P;
    public final VK_Q : Int = KeyEvent.VK_Q;
    public final VK_R : Int = KeyEvent.VK_R;
    public final VK_S : Int = KeyEvent.VK_S;
    public final VK_T : Int = KeyEvent.VK_T;
    public final VK_U : Int = KeyEvent.VK_U;
    public final VK_V : Int = KeyEvent.VK_V;
    public final VK_W : Int = KeyEvent.VK_W;
    public final VK_X : Int = KeyEvent.VK_X;
    public final VK_Y : Int = KeyEvent.VK_Y;
    public final VK_Z : Int = KeyEvent.VK_Z;
    public final VK_OPEN_BRACKET : Int = KeyEvent.VK_OPEN_BRACKET;
    public final VK_BACK_SLASH : Int = KeyEvent.VK_BACK_SLASH;
    public final VK_CLOSE_BRACKET : Int = KeyEvent.VK_CLOSE_BRACKET;
    public final VK_NUMPAD0 : Int = KeyEvent.VK_NUMPAD0;
    public final VK_NUMPAD1 : Int = KeyEvent.VK_NUMPAD1;
    public final VK_NUMPAD2 : Int = KeyEvent.VK_NUMPAD2;
    public final VK_NUMPAD3 : Int = KeyEvent.VK_NUMPAD3;
    public final VK_NUMPAD4 : Int = KeyEvent.VK_NUMPAD4;
    public final VK_NUMPAD5 : Int = KeyEvent.VK_NUMPAD5;
    public final VK_NUMPAD6 : Int = KeyEvent.VK_NUMPAD6;
    public final VK_NUMPAD7 : Int = KeyEvent.VK_NUMPAD7;
    public final VK_NUMPAD8 : Int = KeyEvent.VK_NUMPAD8;
    public final VK_NUMPAD9 : Int = KeyEvent.VK_NUMPAD9;
    public final VK_MULTIPLY : Int = KeyEvent.VK_MULTIPLY;
    public final VK_ADD : Int = KeyEvent.VK_ADD;
    public final VK_SEPARATER : Int = KeyEvent.VK_SEPARATER;
    public final VK_SEPARATOR : Int = KeyEvent.VK_SEPARATOR;
    public final VK_SUBTRACT : Int = KeyEvent.VK_SUBTRACT;
    public final VK_DECIMAL : Int = KeyEvent.VK_DECIMAL;
    public final VK_DIVIDE : Int = KeyEvent.VK_DIVIDE;
    public final VK_DELETE : Int = KeyEvent.VK_DELETE;
    public final VK_NUM_LOCK : Int = KeyEvent.VK_NUM_LOCK;
    public final VK_SCROLL_LOCK : Int = KeyEvent.VK_SCROLL_LOCK;
    public final VK_F1 : Int = KeyEvent.VK_F1;
    public final VK_F2 : Int = KeyEvent.VK_F2;
    public final VK_F3 : Int = KeyEvent.VK_F3;
    public final VK_F4 : Int = KeyEvent.VK_F4;
    public final VK_F5 : Int = KeyEvent.VK_F5;
    public final VK_F6 : Int = KeyEvent.VK_F6;
    public final VK_F7 : Int = KeyEvent.VK_F7;
    public final VK_F8 : Int = KeyEvent.VK_F8;
    public final VK_F9 : Int = KeyEvent.VK_F9;
    public final VK_F10 : Int = KeyEvent.VK_F10;
    public final VK_F11 : Int = KeyEvent.VK_F11;
    public final VK_F12 : Int = KeyEvent.VK_F12;
    public final VK_F13 : Int = KeyEvent.VK_F13;
    public final VK_F14 : Int = KeyEvent.VK_F14;
    public final VK_F15 : Int = KeyEvent.VK_F15;
    public final VK_F16 : Int = KeyEvent.VK_F16;
    public final VK_F17 : Int = KeyEvent.VK_F17;
    public final VK_F18 : Int = KeyEvent.VK_F18;
    public final VK_F19 : Int = KeyEvent.VK_F19;
    public final VK_F20 : Int = KeyEvent.VK_F20;
    public final VK_F21 : Int = KeyEvent.VK_F21;
    public final VK_F22 : Int = KeyEvent.VK_F22;
    public final VK_F23 : Int = KeyEvent.VK_F23;
    public final VK_F24 : Int = KeyEvent.VK_F24;
    public final VK_PRINTSCREEN : Int = KeyEvent.VK_PRINTSCREEN;
    public final VK_INSERT : Int = KeyEvent.VK_INSERT;
    public final VK_HELP : Int = KeyEvent.VK_HELP;
    public final VK_META : Int = KeyEvent.VK_META;
    public final VK_BACK_QUOTE : Int = KeyEvent.VK_BACK_QUOTE;
    public final VK_QUOTE : Int = KeyEvent.VK_QUOTE;
    public final VK_KP_UP : Int = KeyEvent.VK_KP_UP;
    public final VK_KP_DOWN : Int = KeyEvent.VK_KP_DOWN;
    public final VK_KP_LEFT : Int = KeyEvent.VK_KP_LEFT;
    public final VK_KP_RIGHT : Int = KeyEvent.VK_KP_RIGHT;
    public final VK_DEAD_GRAVE : Int = KeyEvent.VK_DEAD_GRAVE;
    public final VK_DEAD_ACUTE : Int = KeyEvent.VK_DEAD_ACUTE;
    public final VK_DEAD_CIRCUMFLEX : Int = KeyEvent.VK_DEAD_CIRCUMFLEX;
    public final VK_DEAD_TILDE : Int = KeyEvent.VK_DEAD_TILDE;
    public final VK_DEAD_MACRON : Int = KeyEvent.VK_DEAD_MACRON;
    public final VK_DEAD_BREVE : Int = KeyEvent.VK_DEAD_BREVE;
    public final VK_DEAD_ABOVEDOT : Int = KeyEvent.VK_DEAD_ABOVEDOT;
    public final VK_DEAD_DIAERESIS : Int = KeyEvent.VK_DEAD_DIAERESIS;
    public final VK_DEAD_ABOVERING : Int = KeyEvent.VK_DEAD_ABOVERING;
    public final VK_DEAD_DOUBLEACUTE : Int = KeyEvent.VK_DEAD_DOUBLEACUTE;
    public final VK_DEAD_CARON : Int = KeyEvent.VK_DEAD_CARON;
    public final VK_DEAD_CEDILLA : Int = KeyEvent.VK_DEAD_CEDILLA;
    public final VK_DEAD_OGONEK : Int = KeyEvent.VK_DEAD_OGONEK;
    public final VK_DEAD_IOTA : Int = KeyEvent.VK_DEAD_IOTA;
    public final VK_DEAD_VOICED_SOUND : Int = KeyEvent.VK_DEAD_VOICED_SOUND;
    public final VK_DEAD_SEMIVOICED_SOUND : Int = KeyEvent.VK_DEAD_SEMIVOICED_SOUND;
    public final VK_AMPERSAND : Int = KeyEvent.VK_AMPERSAND;
    public final VK_ASTERISK : Int = KeyEvent.VK_ASTERISK;
    public final VK_QUOTEDBL : Int = KeyEvent.VK_QUOTEDBL;
    public final VK_LESS : Int = KeyEvent.VK_LESS;
    public final VK_GREATER : Int = KeyEvent.VK_GREATER;
    public final VK_BRACELEFT : Int = KeyEvent.VK_BRACELEFT;
    public final VK_BRACERIGHT : Int = KeyEvent.VK_BRACERIGHT;
    public final VK_AT : Int = KeyEvent.VK_AT;
    public final VK_COLON : Int = KeyEvent.VK_COLON;
    public final VK_CIRCUMFLEX : Int = KeyEvent.VK_CIRCUMFLEX;
    public final VK_DOLLAR : Int = KeyEvent.VK_DOLLAR;
    public final VK_EURO_SIGN : Int = KeyEvent.VK_EURO_SIGN;
    public final VK_EXCLAMATION_MARK : Int = KeyEvent.VK_EXCLAMATION_MARK;
    public final VK_INVERTED_EXCLAMATION_MARK : Int = KeyEvent.VK_INVERTED_EXCLAMATION_MARK;
    public final VK_LEFT_PARENTHESIS : Int = KeyEvent.VK_LEFT_PARENTHESIS;
    public final VK_NUMBER_SIGN : Int = KeyEvent.VK_NUMBER_SIGN;
    public final VK_PLUS : Int = KeyEvent.VK_PLUS;
    public final VK_RIGHT_PARENTHESIS : Int = KeyEvent.VK_RIGHT_PARENTHESIS;
    public final VK_UNDERSCORE : Int = KeyEvent.VK_UNDERSCORE;
    public final VK_WINDOWS : Int = KeyEvent.VK_WINDOWS;
    public final VK_CONTEXT_MENU : Int = KeyEvent.VK_CONTEXT_MENU;
    public final VK_FINAL : Int = KeyEvent.VK_FINAL;
    public final VK_CONVERT : Int = KeyEvent.VK_CONVERT;
    public final VK_NONCONVERT : Int = KeyEvent.VK_NONCONVERT;
    public final VK_ACCEPT : Int = KeyEvent.VK_ACCEPT;
    public final VK_MODECHANGE : Int = KeyEvent.VK_MODECHANGE;
    public final VK_KANA : Int = KeyEvent.VK_KANA;
    public final VK_KANJI : Int = KeyEvent.VK_KANJI;
    public final VK_ALPHANUMERIC : Int = KeyEvent.VK_ALPHANUMERIC;
    public final VK_KATAKANA : Int = KeyEvent.VK_KATAKANA;
    public final VK_HIRAGANA : Int = KeyEvent.VK_HIRAGANA;
    public final VK_FULL_WIDTH : Int = KeyEvent.VK_FULL_WIDTH;
    public final VK_HALF_WIDTH : Int = KeyEvent.VK_HALF_WIDTH;
    public final VK_ROMAN_CHARACTERS : Int = KeyEvent.VK_ROMAN_CHARACTERS;
    public final VK_ALL_CANDIDATES : Int = KeyEvent.VK_ALL_CANDIDATES;
    public final VK_PREVIOUS_CANDIDATE : Int = KeyEvent.VK_PREVIOUS_CANDIDATE;
    public final VK_CODE_INPUT : Int = KeyEvent.VK_CODE_INPUT;
    public final VK_JAPANESE_KATAKANA : Int = KeyEvent.VK_JAPANESE_KATAKANA;
    public final VK_JAPANESE_HIRAGANA : Int = KeyEvent.VK_JAPANESE_HIRAGANA;
    public final VK_JAPANESE_ROMAN : Int = KeyEvent.VK_JAPANESE_ROMAN;
    public final VK_KANA_LOCK : Int = KeyEvent.VK_KANA_LOCK;
    public final VK_INPUT_METHOD_ON_OFF : Int = KeyEvent.VK_INPUT_METHOD_ON_OFF;
    public final VK_CUT : Int = KeyEvent.VK_CUT;
    public final VK_COPY : Int = KeyEvent.VK_COPY;
    public final VK_PASTE : Int = KeyEvent.VK_PASTE;
    public final VK_UNDO : Int = KeyEvent.VK_UNDO;
    public final VK_AGAIN : Int = KeyEvent.VK_AGAIN;
    public final VK_FIND : Int = KeyEvent.VK_FIND;
    public final VK_PROPS : Int = KeyEvent.VK_PROPS;
    public final VK_STOP : Int = KeyEvent.VK_STOP;
    public final VK_COMPOSE : Int = KeyEvent.VK_COMPOSE;
    public final VK_ALT_GRAPH : Int = KeyEvent.VK_ALT_GRAPH;
    public final VK_BEGIN : Int = KeyEvent.VK_BEGIN;
    public final VK_UNDEFINED : Int = KeyEvent.VK_UNDEFINED;
    public function new() {
    }
}

