# KloubiX OS - A self developed non-Linux operating system (https://github.com/mkloubert/kloubix-os)
# Copyright (C) 2025  Marcel Joachim Kloubert
# 
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
# 
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
# 
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.


NASM      := nasm
XORRISO   := xorriso
BUILD_DIR := build
ISO_ROOT  := iso_root
DIST_DIR  := dist

all: iso

$(BUILD_DIR)/boot.bin: boot/boot.asm
	mkdir -p $(BUILD_DIR)
	$(NASM) -f bin $< -o $@

# 1.44MB "Floppy" erstellen und den Bootsektor vorne reinschreiben
$(BUILD_DIR)/boot.img: $(BUILD_DIR)/boot.bin
	mkdir -p $(BUILD_DIR)
	dd if=/dev/zero of=$@ bs=512 count=2880
	dd if=$(BUILD_DIR)/boot.bin of=$@ conv=notrunc

# ISO mit El-Torito (Floppy-Emulation) erstellen
iso: $(BUILD_DIR)/boot.img
	mkdir -p $(ISO_ROOT) $(DIST_DIR)
	cp $(BUILD_DIR)/boot.img $(ISO_ROOT)/
	$(XORRISO) -as mkisofs \
		-o $(DIST_DIR)/kloubix.iso \
		-b boot.img \
		-c boot.cat \
		-V KLOUBIX_OS \
		$(ISO_ROOT)
	@echo "Fertig: $(DIST_DIR)/kloubix.iso"

clean:
	rm -rf $(BUILD_DIR) $(ISO_ROOT) $(DIST_DIR)

.PHONY: all iso clean
