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
import org.allbinary.graphics.displayable.CanvasStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.AbFile;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.media.image.ImagePersistanceUtil;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageProcessorInputCompositeInterface;
import org.allbinary.media.image.ImageUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JPanel;

@:allow(org.allbinary.image.gui) class CreateIconImagesJPanel extends JPanel implements ImageProcessorInputCompositeInterface {
    public final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private var imageProcessorInput : ImageProcessorInput;
    public function new(imageProcessorInput : ImageProcessorInput) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        initComponents();
        this.imageProcessorInput = imageProcessorInput;
        var numberStringArray : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy([for (index in 0...101) null]);
        numberStringArray[0] = Std.string(-1);
        for (index in 1...100) {
            numberStringArray[index] = Std.string(index);
        }
        final araster : Raster = this.imageProcessorInput.getBufferedImageArray()[0].getAlphaRaster();
        if (araster == null) {
            trace("there is no Alpha channel!!!!!!!!!");
        } else {
            trace("Alpha channel found !");
        }
    }

    public function process() : Void {
        new CreateIconImagesJPanel_Anon_process_1(this).start();
    }

    public function getImageProcessorInput() : ImageProcessorInput {
        return this.imageProcessorInput;
    }

    public function setImageProcessorInput(imageProcessorInput : ImageProcessorInput) : Void {
        this.imageProcessorInput = imageProcessorInput;
    }

    private function initComponents() : Void {
        this.aboveJButton = new JButton();
        this.aboveJButton.setText("Process");
        this.aboveJButton.addActionListener(new CIIJP_Anon_initComponents_1_02jevbl(this));
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(aboveJButton).addGap(0, 335, Short.MAX_VALUE)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(aboveJButton).addContainerGap(286, Short.MAX_VALUE)));
    }

    private function aboveJButtonActionPerformed(evt : ActionEvent) : Void {
        this.process();
    }

    private var aboveJButton : JButton = null;
}

