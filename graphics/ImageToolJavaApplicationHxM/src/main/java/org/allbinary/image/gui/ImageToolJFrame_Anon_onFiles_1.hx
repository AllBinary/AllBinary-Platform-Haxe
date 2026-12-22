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
package org.allbinary.image.gui;

//import java.awt.image.BufferedImage;
import jre.io.File;
import jre.util.Arrays;
import jre.util.Comparator;
//import javax.imageio.ImageIO;
import org.allbinary.gui.dialog.FileJDialog;
import org.allbinary.gui.dialog.FileJDialogListenerInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageProcessorInputCompositeInterface;
import org.allbinary.media.image.analysis.ColorRange;
import org.allbinary.media.image.analysis.ColorRangeInterface;
import org.allbinary.media.image.analysis.ImageAnalysis;
import org.allbinary.media.image.analysis.ImageAnalysisResults;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.GridLayout;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.JButton;
//import javax.swing.JDialog;
//import javax.swing.JFrame;
//import javax.swing.JLabel;
//import javax.swing.JMenu;
//import javax.swing.JMenuBar;
//import javax.swing.JMenuItem;
//import javax.swing.JPanel;
//import javax.swing.JTextField;
//import javax.swing.WindowConstants;
import org.jdesktop.layout.GroupLayout;
import org.jdesktop.layout.LayoutStyle;

@:allow(org.allbinary.image.gui) class ImageToolJFrame_Anon_onFiles_1 implements Comparator<Any> {
    public function new() {
    }

    public function compare(file1 : File, file2 : File) : Int {
        final fileNameIndexValue1 : Int = extractIndexNumberIfAnyFromFileName(file1.getName());
        final fileNameIndexValue2 : Int = extractIndexNumberIfAnyFromFileName(file2.getName());
        return fileNameIndexValue1 - fileNameIndexValue2;
    }

    private function extractIndexNumberIfAnyFromFileName(name : String) : Int {
        var i : Int = 0;
        try {
            final start : Int = name.lastIndexOf(String.fromCharCode("_".code)) + 1;
            final end : Int = name.lastIndexOf(String.fromCharCode(".".code));
            final number : String = name.substring(start, end);
            i = jre.lang.Integer.parseInt(number);
        } catch (e : haxe.Exception) {
            i = 0;
        }
        return i;
    }

}

