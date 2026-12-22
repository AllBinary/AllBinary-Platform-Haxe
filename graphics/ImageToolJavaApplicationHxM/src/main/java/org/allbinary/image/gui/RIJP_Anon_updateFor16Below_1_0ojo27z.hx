/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
//import java.awt.image.Raster;
import jre.io.File;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileWrapperUtil;
import org.allbinary.media.image.ImagePersistanceUtil;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageProcessorInputCompositeInterface;
import org.allbinary.media.image.ImageUtil;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.DefaultComboBoxModel;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JComboBox;
//import javax.swing.JLabel;
//import javax.swing.JPanel;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;

@:allow(org.allbinary.image.gui) class RIJP_Anon_updateFor16Below_1_0ojo27z extends Thread {
    public var jouter : ResizeImageJPanel;
    public function new(jouter : ResizeImageJPanel) {
        super();
        this.jouter = jouter;
    }

    public override function run() : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            final imageProcessorInput : ImageProcessorInput = jouter.getImageProcessorInput();
            final size : Int = imageProcessorInput.getBufferedImageArray().length;
            final bufferedImageArray : haxe.ds.Vector<BufferedImage> = imageProcessorInput.getBufferedImageArray();
            var bufferedImage : BufferedImage = null;
            for (index in 0...size) {
                bufferedImage = bufferedImageArray[0];
                jouter.jTextField1.setText(Std.string(cast (((jre.lang.JavaNumber.divide(bufferedImage.getWidth(), 16)) + 1) * 16)));
                jouter.jTextField2.setText(Std.string(cast (((jre.lang.JavaNumber.divide(bufferedImage.getHeight(), 16)) + 1) * 16)));
            }
            jouter.getParent().repaint();
        } catch (e : haxe.Exception) {
            logUtil.put(jouter.commonStrings.EXCEPTION, this, jouter.commonStrings.RUN, e);
        }
    }

}

