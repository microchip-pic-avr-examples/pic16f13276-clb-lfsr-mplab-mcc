/**
 *  @file clbBitstream.s
 *
 *  @brief CLB bitstream data for the PIC16F132xy device family
 *
 **/
/*
© [2026] Microchip Technology Inc. and its subsidiaries.

    Subject to your compliance with these terms, you may use Microchip 
    software and any derivatives exclusively with Microchip products. 
    You are responsible for complying with 3rd party license terms  
    applicable to your use of 3rd party software (including open source  
    software) that may accompany Microchip software. SOFTWARE IS ?AS IS.? 
    NO WARRANTIES, WHETHER EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS 
    SOFTWARE, INCLUDING ANY IMPLIED WARRANTIES OF NON-INFRINGEMENT,  
    MERCHANTABILITY, OR FITNESS FOR A PARTICULAR PURPOSE. IN NO EVENT 
    WILL MICROCHIP BE LIABLE FOR ANY INDIRECT, SPECIAL, PUNITIVE, 
    INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE, COST OR EXPENSE OF ANY 
    KIND WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED, EVEN IF 
    MICROCHIP HAS BEEN ADVISED OF THE POSSIBILITY OR THE DAMAGES ARE 
    FORESEEABLE. TO THE FULLEST EXTENT ALLOWED BY LAW, MICROCHIP?S 
    TOTAL LIABILITY ON ALL CLAIMS RELATED TO THE SOFTWARE WILL NOT 
    EXCEED AMOUNT OF FEES, IF ANY, YOU PAID DIRECTLY TO MICROCHIP FOR 
    THIS SOFTWARE.
*/

/*
    The bitstream data can be accesed from C source code by referencing the 'start_clb_config' symbol as such:

    extern uint16_t start_clb_config;
    uint16_t clbStartAddress = (uint16_t) &start_clb_config;

    IMPORTANT: You must always use the address of these symbols and not the value of the symbols themselves.
               If values instead of addresses are used, the linker will silently generate incorrect code.

    uint16_t clbStartAddress = start_clb_config; // This is incorrect!

    NOTE: This module requires C preprocessing.
          This can be enabled via the command line option: -xassembler-with-cpp
*/


#include <xc.inc>

#if !( defined(_16F13214) || defined(_16F13215) || defined(_16F13216) || \
	defined(_16F13224) || defined(_16F13225) || defined(_16F13226) || \
	defined(_16F13244) || defined(_16F13245) || defined(_16F13246) || \
	defined(_16F13254) || defined(_16F13255) || defined(_16F13256) || \
	defined(_16F13274) || defined(_16F13275) || defined(_16F13276) )      
	   
    #warning This assembly file is intended to be used only with the PIC16F132xy device family!
#endif

GLOBAL  _start_clb_config
GLOBAL  _end_clb_config

PSECT  clb_config,global,class=STRCODE,delta=2,noexec,optim=

ALIGN 256
_start_clb_config:
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x0000
    DW  0x002D
    DW  0x0000
    DW  0x03E1
    DW  0x3C1F
    DW  0x21F0
    DW  0x3E1F
    DW  0x03F0
    DW  0x3E1F
    DW  0x03E1
    DW  0x3E1F
    DW  0x03E1
    DW  0x3DFF
    DW  0x1E00
    DW  0x3E1F
    DW  0x03F0
    DW  0x3FFF
    DW  0x03FE
    DW  0x181F
    DW  0x03E1
    DW  0x3C1F
    DW  0x21F0
    DW  0x3FFF
    DW  0x004F
    DW  0x3E1F
    DW  0x03E1
    DW  0x3E1F
    DW  0x33F8
    DW  0x0405
    DW  0x3E30
    DW  0x3E1F
    DW  0x03F0
    DW  0x3E88
    DW  0x387C
    DW  0x0680
    DW  0x211A
    DW  0x0C40
    DW  0x2E00
    DW  0x3E1F
    DW  0x03F0
    DW  0x3E1F
    DW  0x03E1
    DW  0x3E1F
    DW  0x28B5
    DW  0x3D5F
    DW  0x15FC
    DW  0x3F84
    DW  0x33EC
    DW  0x3F08
    DW  0x3424
    DW  0x06E2
    DW  0x0135
    DW  0x3C06
    DW  0x15F0
    DW  0x19E1
    DW  0x387E
    DW  0x061F
    DW  0x3C98
    DW  0x1383
    DW  0x0115
    DW  0x3CA4
    DW  0x3E50
    DW  0x1BFF
    DW  0x28DA
    DW  0x021F
    DW  0x03E1
    DW  0x3E1F
    DW  0x33F8
    DW  0x059F
    DW  0x19FA
    DW  0x155F
    DW  0x2BEA
    DW  0x3E08
    DW  0x2BEA
    DW  0x0FE2
    DW  0x2915
    DW  0x3D5F
    DW  0x15F0
    DW  0x3E1F
    DW  0x03F0
    DW  0x3E1F
    DW  0x3FE0
    DW  0x15FF
    DW  0x03E1
    DW  0x3C1F
    DW  0x21F0
    DW  0x3E1F
    DW  0x03F0
    DW  0x3F86
    DW  0x20DC
    DW  0x191F
    DW  0x23F1
    DW  0x3D1F
    DW  0x11F8
    DW  0x3F1F
    DW  0x23E8
    DW  0x3F1F
    DW  0x23F1
    DW  0x3D1F
    DW  0x01E0
    DW  0x3000
    DW  0x0000
    DW  0x0000
    DW  0x3800
    DW  0x0002
_end_clb_config:

 