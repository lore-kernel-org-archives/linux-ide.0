Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798264762;
	b=FOqAPYQgRDZiefRYiazoewh5bc/izkwdUa6KvDCzjYY+h4T90XKRvKv9onRFTThuL5J5
	 gMMSyKgC87sMl096ozIAQx6nWl7GlKf++YRyzy0o9allqqCvZ+8T9o6N4kIZBn027icDA
	 PhYW4nO3rQDth8d48qT/2z+fYQofajzjQSLUcj2E6r8GKVQi5Hq/YCUmn0BqpzcSd2t6j
	 IKMG3Iy64q1OT32czKPIJc+EH44vBUpgEUYkZ+e+robkGgEe+ND/w6CIZofnpOVJIy7iz
	 V4fnQEHXlgzVQZ8pHLznLZV+vsruFsQkus0mx2q1ORiju06uPRhXtKJxpKhz3sfwUjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798264762;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oxBt3VftWC0up8lqal7skWtjpbgHMU2NPOvqSSeElQU=;
	b=GpIJsPUUdVJ2/dQr5jEWeI7QywPRwhF/a+wZuy2gi5lDmh1gYPRYAFhmfO6FuM2MFTN1
	 BWFV+eMRgzd3hJQ7VR95n/AvRNhE4IADZ2FSnwSuNILBaXBDfe9RXqD+VAdoK53quXnmM
	 IILEbbbAfh8t/aO0Tl6GTkRukEDdtIPReNJE095q5s9WYVkTgYOXn3PBWe1Pzscm1xSUU
	 bVxNtbDDWO6bRMx5JyZAljefd11YqQlRrnfsbNox/5vC11GAExnVwiADD2vu37nP1cS1p
	 kYddTx+5Qz03x8jqJLc88y/fifO7wi/4OG4oazlW0KHdD1q35b3r0AGl19QtPoIOcwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RvBaDm5l;
	arc=none smtp.remote-ip=43.163.128.53
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E90606A31A;
	Sat, 26 Dec 2026 05:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E90606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RvBaDm5l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798264751; bh=oxBt3VftWC0up8lqal7skWtjpbgHMU2NPOvqSSeElQU=;
	h=From:To:Cc:Subject:Date;
	b=RvBaDm5l7S4HSisCF5S6tO8dbySml8PQY6xov2K4IPU5gqtCl5b24Qyj0au0cxT0j
	 4KwptGb4IXmih82WYX0Hbecr/Orf2hDWQHUw3IZqFewm73NEUA3LOypQD9T0soaXhv
	 8024Ke2lIIbZAEeYXkwlU1CBYE8bDfKS4RhNBFXw=
Received: from DTEASUS ([240e:604:311:b457:ce38:64fc:a408:efe4])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id EC9354CB; Sat, 26 Dec 2026 13:59:09 +0800
X-QQ-mid: xmsmtpt1798264749ta8v8hsba
Message-ID: <tencent_70F833E919DE54BCEC23AF3DB188D0306F07@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJxhtOtDtJp0jIgC5qKPzAWfmXaixgLnL6YuGnAodXn5bUGaZDPh
	 KuZr4dOUjycFAGHpD+jKiMNgtelFwH/VSEfZYeLT7TlCWR7I2hXx6hm8B7/VqeFSkjMSbem3I3cg
	 6oTOSWQaJxCQDnjhRw6mFPqQJFzS/16nlR5+FNF4laywrcoyc4NCrHdD60dc+L97SnhKpzMtlRe0
	 fVLRSqf3TJMiop9IXFgNw2xR0Coz7V4s5dj/8pP+lyq/bSbZsZSu0A2R9ApiDXQVCu+VLHpaCk6z
	 WwDcJtqHYjgzA+Ecgk6NuFFiCY7VBqqI733JnrbkidWNPj8iVF9AgVro4ESgiSudqed7jtd/JrVE
	 xuo6jQnphpLRGkWWfQhfeTlutq6qMJqTZm8M83S83w4HWswaQ5yW4mUpqcpLCLl1uBx5yqph9LHH
	 te3e+0GEirrjnIC1trm0zH+d1LPghyExpVzIdH3hUsyrXqzU1pZ7lBfdo2RHIDZ3tmD1SXJm5PZH
	 ObCLOGDizQ0p0GCZVfXujapZ+cXtp82YIp9tkO/Bx+EnPzIyjDJt7F+9+iHkyZrQXsXoxRN8+jGH
	 Jtbbs22CbD/MTl4GtarM/9kLlWFcx/ZFwaagC+oXx+REQ7r6npbav0ZB2toyQMwONrg3NBi2nkIM
	 upzldZlGx5Yza2IgFT0kbDJ9NiAwDpCG8m7wGCaddXWBz+dj4VNKVE4O+HmzjQEeNkXk3O7t4XhV
	 IprWHvPljh0yMUtURaTOGM/5e2IKpcpATFsTlSXjqezhKXDrOKeSiAouOKhsLuVskQHA+PvEs1vD
	 LBh2dph/Dx5MvgpjgAkkqO1WDGA7289yTfMVttUlhCjC4q//1st474T9nWVHa0mM9mEKOH0h44SV
	 Oe7VU8y9MxluQ18XasAawk+uT2dKGJ6pE+wTN1VPYpCGt6F9932Sbz7AOUrux80jRqIOBpKMxR1j
	 RorDpMg82o6kYX1Ex597OiOXO0cON8s1pRz8aXzchFV7qbQ7MmXW0Pz3h7zzEPh/e6AtAvh82fFi
	 gSY+TrFyK0o9qEc2byDtCdsojj3+rLUI0XsYEXXStMiXpdBBKinMuHzx6I6rXWK/q08eElNq6iOG
	 NOO3HBkKDzyRJ9N3lmuHsAZVHTmJ500PUW3JB6lXnKwAAoilE=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Yang Zi <2959243019@qq.com>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>,
	linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	2959243019@qq.com
Subject: [PATCH v2] ata: pata_pdc2027x: fix division by zero in pdc_adjust_pll
Date: Sat, 26 Dec 2026 13:59:03 +0800
X-OQ-MSGID: <20261226055903.875724-1-2959243019@qq.com>
X-Mailer: git-send-email 2.98.0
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

pdc_adjust_pll() divides pout_required by pll_clock_khz before checking
that pll_clock_khz is within the valid range. If the PLL input clock is
less than 1000 Hz, pll_clock_khz is 0 and the division triggers a
divide-by-zero error.

Move the sanity check ahead of the division so the invalid input is
rejected before the ratio is computed.

Fixes: 669a5db411d8 ("[libata] Add a bunch of PATA drivers.")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Yang Zi <2959243019@qq.com>
---
Changes in v2:
- Add Fixes tag.
- Collect Reviewed-by from Damien Le Moal.

 drivers/ata/pata_pdc2027x.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/ata/pata_pdc2027x.c b/drivers/ata/pata_pdc2027x.c
index d1d1cfb22e27..c4cff4eafbe8 100644
--- a/drivers/ata/pata_pdc2027x.c
+++ b/drivers/ata/pata_pdc2027x.c
@@ -517,7 +517,7 @@ static void pdc_adjust_pll(struct ata_host *host, long pll_clock, unsigned int b
 	u16 pll_ctl;
 	long pll_clock_khz = pll_clock / 1000;
 	long pout_required = board_idx? PDC_133_MHZ:PDC_100_MHZ;
-	long ratio = pout_required / pll_clock_khz;
+	long ratio;
 	int F, R;
 
 	/* Sanity check */
@@ -527,6 +527,8 @@ static void pdc_adjust_pll(struct ata_host *host, long pll_clock, unsigned int b
 		return;
 	}
 
+	ratio = pout_required / pll_clock_khz;
+
 	dev_dbg(host->dev, "pout_required is %ld\n", pout_required);
 
 	/* Show the current clock value of PLL control register
-- 
2.98.0

