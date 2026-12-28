Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435814;
	b=gK9l2fKQZjAXMkmny8oOQYovtIjJyxpfJtShpwCbZNehXtKedJc8FfaG8aKJO6VBLVoX
	 Qjlo/Mu3ANDUr+JBxeqkKjchBnpvFaWXjNQWr3bWg3MZO5js9aVsoedhsOW0ILrQFavhM
	 hxUQBqfOFhOHn9qg6YQN0qA5DAqaWb8qmS5XHziCMgl9xLgL2itnIw+vleRWkk1vBeUSf
	 7WTFQ8a6gBzF+XNzNtnu/TEUwQhbeJ+SDtvuq6UIOKWr0G+pDECzbXuHo8mcJm12c0sSM
	 7rw3/6suED0rP7seJ1PHmHR1EG+LIO5qtZccHR9Khl2c9ir7FnXmcXEQTgTNIL/i/oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Os//u0U1XMC7x2Xs0M6CyTTgjucHT4xM2cn55Rg9D3M=;
	b=I56qNDcLrCA2geXiGZpVe/pxOmPamQu5DRuRkv4U874lznIALlued8HpFCfiefLdjbe5
	 e4RXph6qlqSn7vJhDRrtTDQF0aW6M17SZaHvlgImZ5SLgOtbTXnN+Fito0y2m/GsIggPF
	 fBWWBubJtaWSgtUFnT4FBQ5QN8OC1zV2SnLL+MtTrPzvp+uLeC1jxjF8DgG6upF4rdiug
	 jXGojlrKi/o6JyClEWEg4+XMV+FW/4BK8pG4kTK+R8jGaIgOF+T+FD+RHpIU00pQrWTtD
	 Sl/5i+M0QsAzbQfK1AoAfBx553ehiRwgnv6wpKZSMjAx4gNtAA4CWj/bqvjISgSa9NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VZs/Ryxg";
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44AC0606A682
	for <linux-ide@vger.kernel.org>; Mon, 28 Dec 2026 05:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44AC0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZs/Ryxg
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b903d98bf6so47490657b3.0
        for <linux-ide@vger.kernel.org>; Sun, 27 Dec 2026 21:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798435813; x=1799040613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Os//u0U1XMC7x2Xs0M6CyTTgjucHT4xM2cn55Rg9D3M=;
        b=VZs/RyxgI1AbwFA8LhWyKx48tExoMtXR9cdz0o/KYD088M5bAgK6ZluvvTYcahg+K+
         41RyhhYG74TXlOlP1GlfUdq0jzYRncdVq2QQPegl7Sz0d0QcuC6bzMbHSLOqbl1LMVu3
         kYRDFx8+nOHYEKv/JAJ24Zqi2uhOUUToCZGYLyV8yC8Poz7cSdSLrJTDFICy4R9q160D
         ENEhv/bFe3r/Kbi1Volfaj/ULqITuu0MiwcKx2U8JbdX3m7Q/OdAPp577EUUOXjR0+r5
         qgV+/QFkRik7kPDCL7GhKO5KRgDhnzDpyDU5guEOaArV61agXjb2h54w8SvZZWRD6CUD
         8IWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798435813; x=1799040613;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Os//u0U1XMC7x2Xs0M6CyTTgjucHT4xM2cn55Rg9D3M=;
        b=LLUGtwE7FMKDHwTznRTyjus8GHWyeGUaq3Uvr4VxCuFTdoD0HUy3IZoCJQFo61lHg6
         e28CRwPZiPZh/fBKjZztul/NMFGRX7qSUHJ4exU10jnVmSHlyrbdTrkcSkCLFLn8E3Qc
         fTEUIbFCEpQCnfjs04/X1L6OQvYdZsDio9pJcElUyXbyaoUeAS5kY2JyNOy7q0zwMP2C
         I41OmB7lzIx9LB2mCJmR/AzpQpvwgdkdrxsN2yhipvqB3ceWy8u7h8U457CvWpbpmN7v
         rB4a7EQkVp0TmlUW29axd+S00eG9McKoqgU/eJE/4STZv/sDERJpNbVcVzQMyP6i7kYw
         KEKA==
X-Gm-Message-State: AB4q+uGl038Uu0vGaXJ2qT98C6CYNKmuz/6gmpSU0zyzDai4JagpfdO2
	uOWyREfSzgK0Ajupd+6nojfEleB/b02jO3VnzIK0lSaIxhNrrkdux552/4DqC1v5
X-Gm-Gg: AZFdTZcCAIIx+ByolICp1e47JFdx09IcKYQ3BCRUxIWm1sxAevpbzfP7onVExm6d2wQ
	Yy/RjuM7YUusUY8uzQb1TPspeUwWrTh1aZUPNzhjrc8eP7k8LmFArV3ygwAWA28++tzd/vcCKoJ
	loiFIzVb8BV0Q+76Ucsl/j7aC3apzi3YPa0IQ/8qkgIr9sBRH6FWY0ls8doAgnOm7BZPV1oYfyO
	CmGZq7fwhtYv5ZwRjoHBKO4qY/wcJOZN1NMv50uyV8EvvraFOVvaM704ehQUI6NArGsYoJaRM05
	3KJm1+aCUGnjAUCw7ZrMBEbrngl85xqlb49so0L/SI/nrRgQM+dpRsgR4HabwFWSKkWSAVBq5tt
	TPmsZiiSrJQnzSdS/5dYOlDiFefU4PVh1Q8EgVmb6PVcAeFjzW9pdC9MiigF4+z7kSLMZGboAGN
	1A8is9bndBaiUcwBBgV1W/Z2hLHh0iblDo7UdPbjw1Iq2SL6XC/aBhAo3yYJsIUpsZZInDX0JT8
	dck4bjTgOgAjFqCm4jR6dWlSJmvfXqYETfW7jWyPsxokGhjxqZdYYGH7mhbYhbBVlsO4HyGus+L
	Sxc32+BnYmnHVvPS0HPL2wSkAvb3DNK//reKuWQ6BKdoyITUIToxofYXC+9tcJ/5hjBjgEzjb29
	qqGF+g1oxYZgfPEKjL2J2ltU7jSAwbnR7uTHSu39uLQMqoV84Gh6xZ5XmHYlqS2y1Kw==
X-Received: by 2002:a05:690c:31a:b0:8b8:fb32:840 with SMTP id 00721157ae682-8b9192989b6mr42854487b3.73.1798435813270;
        Sun, 27 Dec 2026 21:30:13 -0800 (PST)
Received: from AC44917.jackstech.net ([2600:1701:480:546f:f1ec:9f37:2276:9675])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef25dbsm118987197b3.34.2026.12.27.21.30.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 21:30:12 -0800 (PST)
From: Jack Sweeney <jackhsweeney1@gmail.com>
X-Google-Original-From: Jack Sweeney <JackHSweeney1@gmail.com>
To: dlemoal@kernel.org,
	cassel@kernel.org
Cc: linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ata: libata-core: Quirk INTEL SSDSC2KB240G8 max_sectors
Date: Mon, 28 Dec 2026 00:29:44 -0500
Message-ID: <20261228052944.72682-1-JackHSweeney1@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP") increased
the default max_sectors_kb from 1280 KiB to 4096 KiB.

INTEL SSDSC2KB240G8 with FW rev XCV10120 times out when sending I/Os of
size 4096 KiB:

  ata1.00: exception Emask 0x0 SAct 0xffffffff SErr 0x0 action 0x6 frozen
  ata1.00: failed command: READ FPDMA QUEUED
  ata1.00: cmd 60/00:40:e2:bb:81/20:00:0d:00:00/40 tag 8 ncq dma 4194304 in
  ata1.00: status: { DRDY }
  ata1: hard resetting link

This reproduces on demand with parallel 4 MiB O_DIRECT reads: with
max_sectors_kb set to 4096, commands start timing out immediately, while
the same workload with max_sectors_kb set to 4095 completes without
errors.

INTEL SSDSC2KG480G8 and SSDSC2KB480G8 with the same FW rev have the same
problem, and are already quirked with ATA_QUIRK_MAX_SEC, with value 8191
(sectors). Do the same for the SSDSC2KB240G8. The SSDSC2KB240G8 keeps
ATA_QUIRK_ZERO_AFTER_TRIM, which it previously got from the "INTEL*SSD*"
entry.

The timeouts were diagnosed, and this patch written and tested, with the
help of Claude Code.

Fixes: 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Jack Sweeney <JackHSweeney1@gmail.com>
---

Seen on a Supermicro SYS-5018D-FN8T (Intel 8086:8c02 AHCI) running the
Proxmox VE kernel 7.0.14-36-pve.

Tested on the unpatched kernel by changing queue/max_sectors_kb, using 24
threads doing random 4 MiB O_DIRECT reads from hugepage backed buffers:

  max_sectors_kb  duration  data read  avg request  timeouts
  1280            19 s       9446 MiB  1021 KiB     none
  4095            31 s      15835 MiB  2041 KiB     none
  4096            142 s        96 MiB  3937 KiB     yes, 128 failed commands

At 4095 each 4 MiB read is split in two, hence the lower average. All 10
timeouts logged during the five days before the test also had a 4096 KiB
command outstanding.

Also tested with this patch applied to the Proxmox VE 7.0.14-36 kernel
source (reduced driver config, started with kexec), with nothing else
limiting max_sectors_kb:

  ata1.00: Model 'INTEL SSDSC2KB240G8', rev 'XCV10120', applying quirks: zeroaftertrim maxsec
  ata1.00: maxsec quirk is using value: 8191

  max_hw_sectors_kb and max_sectors_kb both came up as 4095. The same
  workload ran for 61 s and read 31567 MiB, with no timeouts and no
  failed commands.

Build-tested on mainline at a79543c10b20 (x86_64, drivers/ata only, W=1,
no warnings). Not booted on mainline.

Same problem as the recent SSDSC2KB480G8 fix:
https://lore.kernel.org/linux-ide/20261203141140.1480089-2-cassel@kernel.org/
I kept a separate entry instead of widening the 480G8 pattern, so that it
does not match models I can't test.

 drivers/ata/libata-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index d4d6759..51ddd46 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4203,6 +4203,7 @@ static const struct ata_dev_quirk_value __ata_dev_max_sec_quirks[] = {
 	{ "LITEON CX1-JB*-HP",		NULL,		1024 },
 	{ "LITEON EP1-*",		NULL,		1024 },
 	{ "DELLBOSS VD",		"MV.R00-0",	8191 },
+	{ "INTEL SSDSC2KB240G8",	"XCV10120",	8191 },
 	{ "INTEL SSDSC2K[BG]480G8",	"XCV10120",	8191 },
 	{ "INTEL SSDSCKKB240G8",	"XC311102",	8191 },
 	{ },
@@ -4470,6 +4471,8 @@ static const struct ata_dev_quirks_entry __ata_dev_quirks[] = {
 
 	{ "Micron*",			NULL,	ATA_QUIRK_ZERO_AFTER_TRIM },
 	{ "Crucial*",			NULL,	ATA_QUIRK_ZERO_AFTER_TRIM },
+	{ "INTEL SSDSC2KB240G8", "XCV10120",	ATA_QUIRK_ZERO_AFTER_TRIM |
+						ATA_QUIRK_MAX_SEC },
 	{ "INTEL SSDSC2K[BG]480G8", "XCV10120",	ATA_QUIRK_ZERO_AFTER_TRIM |
 						ATA_QUIRK_MAX_SEC },
 	{ "INTEL*SSDSC2CT*",		NULL,	ATA_QUIRK_ZERO_AFTER_TRIM |

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.0

