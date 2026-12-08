def snes2rom(addr)
  ((addr & 0x3F0000) >> 1) | (addr & 0x7FFF)
end

def rom2snes(addr)
  ((addr & 0x3F8000) << 1) | (addr & 0x7FFF) | 0x8000
end

class Rom < File
  def abs
    "$#{read(2).unpack1('S<').to_s(16)}"
  end

  def long
    "$#{read(3).unpack1('S<').to_s(16)}"
  end

  def imm8
    "#$#{read(1).ord.to_s(16)}"
  end

  def imm16
    "$#{read(2).unpack1('S<').to_s(16)}"
  end

  def wait(opcode)
    "##{(opcode & 0xf).ord.to_s(16)}"
  end

  def macroize
    @macroizing = true
    @indent = 0
    output = []
    output.push(macroize_instruction) while @macroizing

    # align comments
    largest_comment_index = output.map { |l| l.index(';') }.max
    output.map! do |line|
      parts = line.split(';')
      parts[0].ljust(largest_comment_index) + ';' + parts[1]
    end
    output.join("\n")
  end

  def macroize_instruction
    line = pos
    opcode = read(1).ord
    current_indent = @indent

    macro = case opcode
            when 0x00
              @macroizing = false
              '%AS_END()'
            when 0x01
              '%AS_HALT()'
            when 0x02
              "%AS_WAIT(#{imm8})"
            when 0x03
              "%AS_ONTICK(#{long})"
            when 0x04
              '%AS_ENDTICK()'
            when 0x05
              @indent += 1
              "%AS_LOOP_IMM8(#{imm8})"
            when 0x06
              @indent += 1
              '%AS_LOOP_REG()'
            when 0x07
              @indent -= 1
              '%AS_ENDLOOP()'
            when 0x08
              "%AS_JSL(#{long})"
            when 0x09
              '%AS_RTL()'
            when 0x0a
              "%AS_JSR(#{long})"
            when 0x0b
              length = read(1).ord
              addresses = [*0...length].map { long }
              "%AS_MULTIJSR(#{addresses.join(',')})"
            when 0x0c
              '%AS_RTS()'
            when 0x0d
              "%AS_JML(#{long})"
            when 0x0e
              "%AS_JMP(#{long})"
            when 0x0f
              @macroizing = false
              length = read(1).ord
              addresses = [*0...length].map { long }
              "%AS_MULTIJMP(#{addresses.join(',')})"

            when 0x10
              "%AS_JEQ(#{abs})"
            when 0x11
              "%AS_JNE(#{abs})"
            when 0x12
              "%AS_BREAKEQ(#{abs})"
            when 0x13
              "%AS_BREAKNE(#{abs})"
            when 0x14
              "%AS_SPRITEMAP(#{long})"
            when 0x15
              "%AS_ONDRAW(#{abs})"
            when 0x16
              "%AS_UNK16(#{abs})"
            when 0x17
              "%AS_MOV_REG_IMM16(#{imm16})"
            when 0x18
              "%AS_MOV_REG_ABS(#{abs})"
            when 0x19
              "%AS_MOV_VAR_IMM16(#{imm8}, #{imm16})"
            when 0x1a
              "%AS_MOV_ABS_IMM8(#{abs}, #{imm8})"
            when 0x1b
              "%AS_MOV_ABS_IMM16(#{abs}, #{imm16})"
            when 0x1c
              "%AS_BINOP_VAR(#{imm8}, #{imm8}, #{imm16})"
            when 0x1d
              "%AS_BINOP_ABS_IMM8(#{abs}, #{imm8}, #{imm8})"
            when 0x1e
              "%AS_BINOP_ABS_IMM16(#{abs}, #{imm8}, #{imm16})"
            when 0x1f
              "%AS_BINOP_REG(#{imm8}, #{imm16})"

            when 0x20
              "%AS_MOV_VAR_REG(#{imm8})"
            when 0x21
              "%AS_MOV_REG_VAR(#{imm8})"
            when 0x22
              "%AS_WAIT_VAR(#{imm8})"
            when 0x23
              "%AS_SETPOSE_VAR(#{imm8})"
            when 0x24
              '%AS_UNK24()'
            when 0x25
              '%AS_UNK25()'
            when 0x26
              "%AS_SETXPOS(#{imm16})"
            when 0x27
              "%AS_SETYPOS(#{imm16})"
            when 0x28
              "%AS_ADDXPOS(#{imm16})"
            when 0x29
              "%AS_ADDYPOS(#{imm16})"
            when 0x2A
              "%AS_UNK2A(#{imm8},#{imm16})"
            when 0x2B
              "%AS_UNK2B(#{imm8},#{imm16})"
            when 0x2C
              "%AS_UNK2C(#{imm8},#{imm16})"
            when 0x2D
              "%AS_UNK2D(#{imm8},#{imm16})"
            when 0x2E
              "%AS_UNK2E(#{imm8})"
            when 0x2F
              "%AS_UNK2F(#{imm8},#{imm16})"

            when 0x30
              "%AS_UNK30(#{imm8},#{imm16})"
            when 0x31
              "%AS_UNK31(#{imm8},#{imm16})"
            when 0x32
              "%AS_UNK32(#{imm8},#{imm16})"
            when 0x33
              "%AS_UNK33(#{imm16})"
            when 0x34
              "%AS_UNK34(#{imm8})"
            when 0x35
              "%AS_UNK35(#{imm16})"
            when 0x36..0x3F
              "%AS_UNDEFINED(##{opcode.ord.to_s(16)})"

            when 0x40..0x4F
              "%AS_SETPOSE_IMM8(#{imm8}, #{wait(opcode)})"
            when 0x50..0x5F
              "%AS_ADDPOSE(#{imm8}, #{wait(opcode)})"
            when 0x60..0x6F
              "%AS_INCPOSE(#{wait(opcode)})"
            when 0x70..0x7F
              "%AS_DECPOSE(#{wait(opcode)})"
            when 0x80..0x8F
              "%AS_UNK8x(#{imm16}, #{wait(opcode)})"
            when 0x90..0x9F
              "%AS_UNK9x(#{imm16}, #{wait(opcode)})"
            when 0xA0..0xAF
              "%AS_UNKAx(#{imm16}, #{wait(opcode)})"
            when 0xB0..0xBF
              "%AS_UNKBx(#{imm16}, #{wait(opcode)})"
            when 0xC0..0xCF
              "%AS_ASMCALL(#{long}, #{wait(opcode)})"
            when 0xD0..0xDF
              "%AS_PRESETCALL(#{imm8}, #{wait(opcode)})"
            when 0xE0..0xEF
              "%AS_UNKEx(#{imm8}, #{wait(opcode)})"
            when 0xF0..0xFF
              "%AS_UNKEx(#{imm8}, #{wait(opcode)})"
            end
    ('  ' * current_indent) + macro + " ; #{line.to_s(16)}/#{rom2snes(line).to_s(16)}"
  end
end

rom = Rom.open(ARGV[0], 'rb')
start = snes2rom(ARGV[1].to_i(16))

rom.seek(start)
puts rom.macroize
