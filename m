Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323845;
	b=KCYFtG4bF1w8Z2sghGKIi2jA1+uNpN+st7pMSTc+oMgYsCUOUFzI538kAcstOPZuxO/q
	 1TGC3+uamedou2akRgoiVor5lSfI/yCVyEjJcR+LSpVeWfrKXrgkAI5vZilkKrWkoP6AY
	 vvVuCAGXvxqoB6soWh8pvlwPaQNjBr7SyZTtFOwp3NHi4MKOdn9OjOYAEyqpXCWpGlIb3
	 l0PCAxJPpeQVJcSQfsNqGIN1Q6m05xBwgkt/GBaXnxdVDNXP5geHIWVmhqd8tr38pE1Lp
	 K7XIyWl5531/zKjrMwGZcRefkeoa+liGuMjtsI1+4mNPOhioFVUEOPdJmZ21sNGGkhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=b3dHbmzvGctNUme0lz/6qfK7rwIycCIHSjmGnesne7A=;
	b=OYAwgnnWppIekAOuZnqFYjTbixlFZeP7Y8Mg0ocadP69ilwLKk+nAp3Dxuc95qHnUuQb
	 gtFgHjBczcTUXLbqhDpwvuEqkS5zYcSTnVAyULzypnRTFstSwmCj9IIjJg7QgfzT2UvoI
	 YxQ4xhqL9LpvFkI6NWk5hw7yHRtRC0NJZakQnlT2IYlqidYKAHRwEMQrc7sqUah/ZkMDf
	 cDVcFi8b+M/kBR8n1ReUU/Yb2gN9pILEEAu/gZiq43UA1aoyDhbZUK1AmTZ4uJ3V6/Ibl
	 GgAz/hPPy66JKDwYgLPDol+oCeEPBfdOGsfuwoOqCPFTswTrh0g1rZ6l+XgIz3Tk6Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=156BT8X+;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D80C606A31D;
	Tue, 15 Dec 2026 08:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D80C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=156BT8X+
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jpVm21ljQz8Xrnt;
	Tue, 15 Dec 2026 16:37:22 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797323842;
	bh=mELWW8KoZwEHEizlhhDlQG6pNJucckeMDQVJSs82qdw=;
	h=Date:From:To:Cc:Subject;
	b=156BT8X+X6so5LJkza6xTTMY9cwWQphB/Eq+kVClA84/Zp1ndNuS6nBmp+40XAJPd
	 8GZGij9ovwFg5U0rdLTG6Q2mDPS3jwVQ2oreeNPjIQlfRVl8FKv4n0t3tjVRgVyEgz
	 hiAzcUsjyX5cswBtCQ6vl7d0J8cJicHeQoC8sRCioj5zxMBdC3gCxCLNUJ/V0eoAWG
	 rchxtlO+tIL/4R3gC4zhXwIM5tz1ZrpYZ9KSLtbwFS36HNhwnXWW3/27sjDgqGbymV
	 h/3WaQb27UgGhtXMwVW1lxeS7EabcxEsFZGJQFC6eUsqRg4TFUMgutmQKyHZKmnvlr
	 PnkDwXH2f1UEg==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6BF8bARU064231;
	Tue, 15 Dec 2026 16:37:10 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 15 Dec 2026 16:37:12 +0800 (CST)
X-Zmail-TransId: 2af96b20fc383d9-08011
X-Mailer: Zmail v1.0
Message-ID: <20261215163712432Zf9lWCSO37SDQsHq3KCde@zte.com.cn>
Date: Tue, 15 Dec 2026 16:37:12 +0800 (CST)
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <dlemoal@kernel.org>, <cassel@kernel.org>, <linux-ide@vger.kernel.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIXSBhdGE6IGxpYmF0YTogZml4IGxiYV8yOF9vaygpL2xiYV80OF9vaygpIG92ZXJmbG93?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BF8bARU064231
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Tue, 15 Dec 2026 16:37:22 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B20FC42.000/4jpVm21ljQz8Xrnt

From: Shao Mingyin <shao.mingyin@zte.com.cn>

lba_28_ok() and lba_48_ok() check the end of a transfer with an addition
that can wrap.  A READ(16) or WRITE(16) command submitted through SG_IO
can carry any 64-bit LBA, so an out-of-range block can pass the check and
then be encoded into the ATA taskfile registers with the high bits
dropped.  For example, the non-NCQ LBA28 path accepts block U64_MAX with
a one-sector transfer and encodes LBA 0x0fffffff, which is valid data on
a disk of at least 128 GiB.

Reject the starting block when it is already outside the addressable
range, then check the end of the transfer as before.  This keeps the
existing endpoint and sector-count limits and only rejects requests that
would have wrapped.

Fixes: c6a33e2464ed ("[PATCH] libata CHS: LBA28/LBA48 optimization (revise #6)")
Fixes: 97b697a11b07 ("[libata] LBA28/LBA48 off-by-one bug in ata.h")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG, one vCPU).  The first case
uses a QEMU HARDDISK on ich9-ahci and a two-sector READ(16) at LBA
0xffffffffffffffff, which makes the end-point addition in lba_48_ok()
wrap to zero:

  case                     unpatched                patched
  READ(16) U64_MAX n=2     issued, then 128 s       rejected at once with
                           timeout (Emask 0x4),     sense key 0x05, ASC
                           sense key 0x0b           0x21 (LBA out of range)

The patched kernel returns the error without issuing an ATA command or
entering error handling.  A one-sector READ(16) at LBA 0 succeeds on both
kernels, and a one-sector READ(16) at LBA 0xffffffffffffffff is rejected
by both: with NCQ enabled, the 48-bit check is used and does not wrap for
a single sector.

The second case disables NCQ with libata.force=noncq and uses a 129 GiB
QEMU HARDDISK.  A one-sector WRITE(16) at LBA 0xffffffffffffffff is
issued as an LBA28 write of LBA 0x0fffffff:

  case                     unpatched                patched
  WRITE(16) U64_MAX n=1    accepted; 0x0fffffff     rejected with sense
                           reads back 0x5a          key 0x05, ASC 0x21;
                                                    sector unchanged

The patched kernel returns the error without issuing an ATA command.

 include/linux/ata.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/ata.h b/include/linux/ata.h
index c4fac5f8d4806c30481aea42173026cf08b25df5..ee79377fc58f02b27a87e502d7844bb12456cf38 100644
--- a/include/linux/ata.h
+++ b/include/linux/ata.h
@@ -1050,13 +1050,17 @@ static inline bool ata_ok(u8 status)
 static inline bool lba_28_ok(u64 block, u32 n_block)
 {
 	/* check the ending block number: must be LESS THAN 0x0fffffff */
-	return ((block + n_block) < ((1 << 28) - 1)) && (n_block <= ATA_MAX_SECTORS);
+	return (block < ((u64)1 << 28) - 1) &&
+	       (block + n_block < ((u64)1 << 28) - 1) &&
+	       (n_block <= ATA_MAX_SECTORS);
 }
 
 static inline bool lba_48_ok(u64 block, u32 n_block)
 {
 	/* check the ending block number */
-	return ((block + n_block - 1) < ((u64)1 << 48)) && (n_block <= ATA_MAX_SECTORS_LBA48);
+	return (block < ((u64)1 << 48)) &&
+	       (block + n_block - 1 < ((u64)1 << 48)) &&
+	       (n_block <= ATA_MAX_SECTORS_LBA48);
 }
 
 #define sata_pmp_gscr_vendor(gscr)	((gscr)[SATA_PMP_GSCR_PROD_ID] & 0xffff)

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.43.0
