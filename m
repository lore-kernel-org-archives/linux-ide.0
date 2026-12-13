Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161691;
	b=0X/NISZQuwcDuvD54kPqlJWZlfXUiYXVz3ve7ziz344m8yzwgpdHZNWDv2nhcpU0PDsu
	 A2cN0Myq2Acr1sArnSrSJZU4xs3QGmLOH1G0hMraKhuHti7ZMrUQGr6kA2/w7lqZeWqXO
	 4jDFJ4FFiClhVa9t9TyRLv7w89fEh4PpyGQMPa4RrhBasjpwWPMx7PazBag0pKTzlvDjG
	 /jYjCXiz4jpNWipc0bfC0rWvx58rEtVG7YYSlFcQj5ztiSfErSqMTH1mvFxQgmnbOfwDw
	 VlT4zFl17TCwmFcaRdE5/fYe9kdFrbKS29e1AOupWLWMLaPd4xTaA4nAs6umlX2S5wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4zmqJQjTEnplK5FmMglsW+pxHNAFMxmZmfHWQ2E9Yr8=;
	b=Fy9gtA76qE60mdhQfkDlQPgF33mP7mqHDTG9TFjOkuFOSe14YHCyiGgXioYN1o2jzoio
	 KtNlS6oxBVbDhCjjyGYYN9UirXfjxWWOJCLKZBz1NHbLkYnlFxYV9ywzZmO/qfG7ZThdJ
	 Baul5KjmbM87bMGJZhsqbKazUaKFKzSRXxS01HftdgVtP7vVZFm+24CYbOv15jkiv2OrV
	 czs7GRVQzL2spRbMEbGkJ0+OJkYnWi3nGG7ZUNr9jgvRAHugS9hny0GK+aj1uias2exeu
	 UDbwcD/jyQscVeMTD9niY+pMsM2mo0My/37xdY27ma/vfBlwg0YQagbOiosRcruIFnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZiX6B+d;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEED60A3828
	for <linux-ide@vger.kernel.org>; Sun, 13 Dec 2026 11:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BEED60A3828
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZiX6B+d
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so10187125e9.1
        for <linux-ide@vger.kernel.org>; Sun, 13 Dec 2026 03:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161690; x=1797766490; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4zmqJQjTEnplK5FmMglsW+pxHNAFMxmZmfHWQ2E9Yr8=;
        b=RZiX6B+dOlpBYKRXE1lmQpA4RvMg18feOwuaX/lVCuT+67cbCD2upNJ+vqs9GkZQo+
         V56c5OoaTv3kRlWrTi9ENRZo6nUAXXfuipZa86q0Z6U/04Nyot5WZxwBW3m4FiYFkgRR
         3to+fq+AWMNr4tewzkDk4IIvglrqj6sMiBsKMk1XPRdTm4tZ84p7ysVV/ZW8wucDNFGV
         KGXJNxtqOyiesZJ96PvxcTHDb93tXhIbTi4AJwObapk44UFDXkLq6mgm2JxxKX+dYP3C
         6LondNU2rrqGREI5UqFB52DwjhMpOGseRDBKpxrY92SOgoYkAVh0v2/VelU2foVG8teu
         P69g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161690; x=1797766490;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4zmqJQjTEnplK5FmMglsW+pxHNAFMxmZmfHWQ2E9Yr8=;
        b=tkOlIwuiEd/aTzALRJzIPmEHPFB2LqAL1J6SL9pZo+omJUpAEoN232m1WRBs9N0ns9
         IMQs5nMTegkyyFDu3Dx+Aenyz4WxhMVV6iEpI91ixNbhmEsY35DQ7bEOI9N3Y6/8xAsy
         tTOCPQuufMPqPNdgn+RVYyhHVPbTwzAaHE7U6aNgkQKxtDKuD3+sBzU144s8mstBzstN
         IAZiWRWGic8G7elGFx3bE8mDO+5khk5VRv//i2cBZsj3Ao/5prq/j3lBk7bN3J9Vowwh
         dN6iEKPp0z9mc9BBZmvjjpyYx8HgnbFJbmvV1PNaZS+DXmj6A36FO+RZ7vMYs6R7P+J4
         wqtg==
X-Forwarded-Encrypted: i=1; AL+hErFiJfX5LHv7GfR29NZu79QhCNEC7yELDt+Z4Ixek78ndHbkikLMa+hNYWKKWockgNkXI8/kWZFivkU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aZ0AJN5V+2Wn2qryk3+rpYlBq/ugFVVZSoaXJgyvPx5uxMY5T
	JbH0mjXzD4PcnliAQMcTLdEUNaMZfsr5OJ7JmLDRQlLpipogMOep7iVG7zALo95n
X-Gm-Gg: AZFdTZeAFD+J5rmx/QF/2u8TnBJ1vcpPm2yine5oxXvm5JzZ65S15laD8fGt7amZUws
	NXRB5I7E0NCXUT03/JIhF1Ib9urZCe4yx0yIPymY+O9xkIl0zo7Ehdk2sC3byhyAn8l/TjR1tRE
	8YWWQBMK5UsfKMbVGJhQ/xZbD2UQNv1wCtMAA2gtP1p20FwlyF9gVhbKUyitkwxJW64OYvoiha8
	tNE1g+ljKHGy0WD9ak+BxOGHuqRedy2eTGQacNb1eHxp1ZbLYuNp+9HfY62PZV7qLMETCt2YCFr
	ebmWUSZlYLDEQ8MSw54Mo3HzsPOMbJhxLWEy/XEfoRmUjPRvkU647fzVYC5xM5X8G6ENgRBr9Xs
	WHrPkSxxLibeDzybq80SabGqz0lJQnFMizd3gx9/yiU5fCCDE+NIBGIl0K0fq9Hjmy31eZyAMbm
	zoopAkMYWZaTlNGwzhd3v6ysDpfqB5KdMUvt8x92bG5AIenkpP5ySjDDgfa8HxMNL7sEQWGVSKC
	YLDwBW92qJoxQC0BtPaxyEypB20ihD7Q3hyab8CkXetc89knu/l++0INVlzD4Kt/1bRma7EP60E
	cf7xrUzXhxXe+hLsJjlaJ3b9YA3SzgUD+/IzRkaH5d5G9S2Tu0e4Wy2Qk2CLJ9A2BX5i1dveMpP
	NwJz5BQTmHtwz/pWaqRlypn/oruG4OXk=
X-Received: by 2002:a05:600c:800e:b0:4bc:67b9:d1f2 with SMTP id 5b1f17b1804b1-4bc67b9d3a0mr32212285e9.1.1797161689626;
        Sun, 13 Dec 2026 03:34:49 -0800 (PST)
Received: from snowdrop.snailnet.com (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm117752045e9.1.2026.12.13.03.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:49 -0800 (PST)
From: David Laight <david.laight.linux@gmail.com>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-ide@vger.kernel.org
Cc: David Laight <david.laight.linux@gmail.com>
Subject: [PATCH next] ahci: Fix ahci_led_show() to actually return the status of all the leds
Date: Sun, 13 Dec 2026 11:34:37 +0000
Message-Id: <20261213113437.1425558-1-david.laight.linux@gmail.com>
X-Mailer: git-send-email 2.39.5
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

The code loops through the links and calls printf() for each.
The return value is the total number of bytes written by all the printf()
but they all write to the start of the buffer.
Replace the printf() with sysfs_emit_at() so the full output is generated.

If the output buffer isn't zeroed (I think it is in current kernels)
then the read may leak random kernel memory following the first '\0'.

This has been broken since the code was added in 2008.
Clearly unused! The output isn't even that useful, with multiple 'links'
(whatever they are) you need the link number as well as the led value.
Compare with the led_store() code which extracts the link number
from high bites of the value (why isn't it "link:value" ??).

The code was moved from ahci.c to libata.h in 2010.
I've put fixes tags for both.

Kernels that don't contain 2efc459d06f1 which adds sysfs_emit_at()
(from 2020) will need a different fix.

Fixes: "18f7ba4c2f4b" ("libata/ahci: enclosure management support")
Fixes: "365cfa1ed5a3" ("ahci: Move generic code into libahci")
Signed-off-by: David Laight <david.laight.linux@gmail.com>
---
 drivers/ata/libahci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ata/libahci.c b/drivers/ata/libahci.c
index 5ce34683d468..152c7e172cb8 100644
--- a/drivers/ata/libahci.c
+++ b/drivers/ata/libahci.c
@@ -1189,7 +1189,7 @@ static ssize_t ahci_led_show(struct ata_port *ap, char *buf)
 
 	ata_for_each_link(link, ap, EDGE) {
 		emp = &pp->em_priv[link->pmp];
-		rc += sprintf(buf, "%lx\n", emp->led_state);
+		rc += sysfs_emit_at(buf, rc, "%lx\n", emp->led_state);
 	}
 	return rc;
 }
-- 
2.39.5

