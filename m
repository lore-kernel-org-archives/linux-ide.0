Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298714;
	b=5pgjKdvJ1alswn19h663XQ16S/ENeg6eCpQgceaJAshViMbRZaTRhqX2Rm/jBchFR1Uq
	 aB9DwvtXiNFvDRRUmXY+QwcD7PKjjjPPfhBcZKsZuDiNtGnxscXimA7RmRKw2O7n9sSlP
	 WAOZ6TNbQMA06nb4RWZ/QF6ki0zApXGCqPK9BKv+Ay2KodnweycPNEZw+5zDblXRZTiId
	 359lymojDeG4iKPQ7i36mn+0yF0wTfaLZDfvIVaOpEazLFtxo9cnmB97+ojxdIHnfebO/
	 AtakgLT/vwTWWEzhM/brcWIrOLIp56F3Wj2LtDHIpU1Ud2ew4A4F0bUtxOaMmMv4HhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dN/nfxp1QMcCfQWomffYbVfpBbtU0rAwayFd5C6T4S8=;
	b=m8cvvFyCV+9P9W9w0dO6CEkXGAiRsfxsfJhvuhKqHiBqJlnwZJ4jJposmuaViIcQTvlc
	 qAAZzRWsKfvgzKQ4IYV5VU1qqV6FbRuyHroCg/Pj6JFEQKqeVCFJofMStCTvCQPSgOOpW
	 6QnQ1Vj+vJqpePoJnvVTIjvJiy7sU8RGt9HHPx2TXGmkadkReR8zQCsItkEtI42qWTjne
	 F1U4G4X8eHW3RhOhKZct0/CiX1spLTcksmCp/tU6gBUEQmTNhEoSeeESFgUNpoO0r9D96
	 KgSf6rWw7RpI3rFgswqsFfQk8dkK//2txrorG9FzA7zrH0+UQDFrfstBXcCJ8vZzD1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0eX9XvtL;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F32606A31D
	for <linux-ide@vger.kernel.org>; Tue, 15 Dec 2026 01:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0eX9XvtL
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8652e4a214bso132489a34.0
        for <linux-ide@vger.kernel.org>; Mon, 14 Dec 2026 17:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298713; x=1797903513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dN/nfxp1QMcCfQWomffYbVfpBbtU0rAwayFd5C6T4S8=;
        b=0eX9XvtLZiXIcOpvpPp5v+9ySMvzSqJze5ovNZ7ceRfmWPFcZyBLr4m/pritrDNGGz
         S2MLqgCZMU5tdWWpk66URtQXYaYIolDuJXom6Eju58/Kzfzrsub3K6jznk+BH5zNKJvu
         MXa46WiS5ml+UTeThbhr/VgVSWGesdqfOw06X1abR2k0R9j/lrzXvJSaXQWYDKjPD66Q
         RCP5oXe7nlqNJIe8RLP8aqF8iJxmm5sroeu91Qr7BLXdxJ70Lc0sGv1jzz9uSEuulGIc
         1CgWRzd6w6CfvneFNThqp2n/fIVM2Llq4rnTVRgrLoCL8fLcVKka8HQ/BE9/3O/mTlw1
         kayA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298713; x=1797903513;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dN/nfxp1QMcCfQWomffYbVfpBbtU0rAwayFd5C6T4S8=;
        b=z5GN9/877xy3p/rhuoOyJNpohqjHJsdku7+zJneC9N9dzNXuMRsNMZVRfp/COtcVAc
         vfgWslgib6qMMedVQ9379ohWZ9zu5QepaRqFpKm4mhYC8GDU/PcDl/QSQor+H4YPCni4
         VC6sW2cac0DTzUpyCkKB6AKfhDcRWqdxuMtn4Cgt44T77+VQUgPoGDnfpqQ9vsX5hKmq
         hi1PTo/SVpeHrSJgkZYyqgAqrPYjhSaRCdUf2jX+sw7XCRrnAee8ivWvaAKKXvjQADRs
         8fbtK5UBxXRUFUkGd8QnVP6MaWldKAQXAOsNl4sOAfLmiHksyWhTBEv57+MVdkrVz+E6
         OjfQ==
X-Gm-Message-State: APuU4Z/diEqMmcHZX6/SiQ0fi5LRR0Cc9BDhpH1nb2wQRN8x7gaV0jTf
	9kqJ477GJWP2UPhOiqrxfJHYMAX1auftZHwQrxpGpmegelZrmvNT9OoRomwlsA==
X-Gm-Gg: AZFdTZf0pYYpu1YQ/KSh1eM+umhwd6QG+CuF6Wq6gMZLeihbopplTb5GVFDe5tMsYH8
	vNK4QHa1GySXMe/xZVq0u9TmSTs/aaoOCf3SDbrkmvTWXDXOZBGi3Gc8sfB4cA3sAarnyhEahtp
	JRIW5xmKBbNzE/IPfek4vXvlBPBSWxMyMs/gK2dKC4pezoOncAcL088GaP2nc/cBC7zA/oL/iyD
	m1zZexkxn0SEIBevoQWBGD25aR1K+qpym0JbUZYEbUW0BBblhmcjcykid2zXLQufm0y/Llyv1xP
	OpObn7ONDQQ2BerxzQDA9Wm4mzWgebotoRgpMfZaB3T1HEsoIib6YFif0ionMDXnKLQVq8aTGXM
	HXRGwxMq2qPYVN8r3dWDk6KRrLgIwApV/3+kfhLKILA7hS3UsnvpRiV0rI6NFExA3SVwy5OCTEV
	PmyXqCHsMufAVmWMA0ZhmYF47sQIkVZOeqs6TXg9gEAFvDus+fn5Pvd6SuYotCvPPzXtVXZSUkS
	TjuCzt/tzFU48XAfa6cw/05Ggq5S2Gv8dBIzK4Ml71WaNqbncEuKV8bsNkTGLKk+LRM3Zs3eQdm
	HppEDuUQyI93lo425hcObL8OXsJFh6nKvxMbLUfIQko1qEADY74c9uvDiNKTxctsSj+zwEWmBk5
	F/3WWoa95dpz74YfJe+UiqZcyoNpP9Tjsnl3j0sSUp9akbtHAiBYlly7XOcMp61weUO/Whmld+d
	y6b1XOtHNwb/hR
X-Received: by 2002:a05:6830:6746:b0:862:a9cc:75cb with SMTP id 46e09a7af769-865509d9665mr679389a34.34.1797298713352;
        Mon, 14 Dec 2026 17:38:33 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865889984e0sm545819a34.0.2026.12.14.17.38.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:38:33 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] ata: pata_sis: read the LPC bridge revision before pci_dev_put()
Date: Tue, 15 Dec 2026 01:38:21 +0000
Message-ID: <20261215013828.2422064-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

sis_init_one() gets the LPC bridge with pci_get_slot(), drops the
reference with pci_dev_put() and then reads lpc_bridge->revision, when
the bridge may already be freed.

Read the revision before dropping the reference, as pata_sl82c105 does
since commit 7700a31039cd ("ata: pata_sl82c105: fix bridge revision
use-after-free").

Fixes: 44c10138fd4b ("PCI: Change all drivers to use pci_device->revision")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
There is no reproduction test: QEMU does not emulate the SiS IDE controller,
so this is compile-tested only (W=1, x86_64 with CONFIG_PATA_SIS=y) on 
libata for-7.4-fixes 948b5510768d.

 drivers/ata/pata_sis.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/ata/pata_sis.c b/drivers/ata/pata_sis.c
index 8262f4f8e6e7..7b28992bede5 100644
--- a/drivers/ata/pata_sis.c
+++ b/drivers/ata/pata_sis.c
@@ -834,6 +834,7 @@ static int sis_init_one (struct pci_dev *pdev, const struct pci_device_id *ent)
 		u16 trueid;
 		u8 prefctl;
 		u8 idecfg;
+		u8 sbrev;
 
 		/* Try the second unmasking technique */
 		pci_read_config_byte(pdev, 0x4a, &idecfg);
@@ -847,9 +848,10 @@ static int sis_init_one (struct pci_dev *pdev, const struct pci_device_id *ent)
 			if (lpc_bridge == NULL)
 				break;
 			pci_read_config_byte(pdev, 0x49, &prefctl);
+			sbrev = lpc_bridge->revision;
 			pci_dev_put(lpc_bridge);
 
-			if (lpc_bridge->revision == 0x10 && (prefctl & 0x80)) {
+			if (sbrev == 0x10 && (prefctl & 0x80)) {
 				chipset = &sis133_early;
 				break;
 			}

base-commit: 948b5510768d82e9578ffcc7ecd1817c42c665a4
-- 
2.56.1

