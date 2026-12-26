Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798266687;
	b=Gpej0EKUxz7KIy2chcJ0K2iYcbFzCboHk+IrH6tNQz0J77CSGufzRuv9oeqEzYtFjuuo
	 HbLw6au5LTOGL0+hRBIaZiuLEmrGBffWKM0ulfREJdbSVLfYIUpOU0alczfqwqQURNyoD
	 jpx6JAv8K3YrW2W9SWorhS4Mvcpporae1V5cl1kwdP381SBuNmQlRQQH67910Vt0HJL1S
	 0QMOzBYbFyYYVM/uFLMaI1IzlObdVSUpCA8md3RrUpPaH8xWgIjSuIlLq0mfGgx/Oppdp
	 y1Kyn2TxtAukridTieAqT/5hJvxpuuKd1YWzxULuI7NfUObB+10e02FsRpVOvWkYPBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798266687;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kSwkcwXm+XwTzwE7Ma+gOVeW1iytlaHtgQC4uNGW59w=;
	b=MuWQ0l6JuJnH95NLDABn0yiKkpo1fdGLL6CTIgMVX5FrbHSYKHEFYJbMFS44oUrydqFH
	 WMrngVbCI5p2PNfnoYVEvPnGnvPqW52IhRvADy94/DI9PjhA/7Lmo0ONZay6Pegr7a4Be
	 kVc4qaB+ZXfQf4JLaG59/fQd7MDpKrZougZEIkny4MBAMS5A2jP0AMWdHJ8mysDuZKbSn
	 cRQ262lkRzjV9zjT1pnSAMaAJFaFwT7wbEh8qb4Ro9AvqZwTjnSFj6Z/k9S824JN7SBDJ
	 pV6ft3guTzmshI1AmCOJX41G+Kkdq1gW8TdB4+qJ/Gn/wTIRuAXK2iL22iTo+Ro2PUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="Y/gJ7tOm";
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21C5606A31A;
	Sat, 26 Dec 2026 06:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Y/gJ7tOm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798266675; bh=kSwkcwXm+XwTzwE7Ma+gOVeW1iytlaHtgQC4uNGW59w=;
	h=From:To:Cc:Subject:Date;
	b=Y/gJ7tOmtX1DtL9poWOWraQGWpIsJ3Z/IDdiz11pJeqFbMfpXm09cuE6dI/Blu/qf
	 YGN5HRLr5LeaJYM3VYdzPVgwx3bFQHnFcFJc3w4Mqr+kBe2SUeBb50kBgBbRIHC54X
	 yXgvj/mu9CWnqSwpbgVJfyH+Nj007R9WnBrsFn+k=
Received: from DTEASUS ([240e:604:312:1646:eb0:32c4:a8de:2b2c])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 7CD3EC68; Sat, 26 Dec 2026 14:31:13 +0800
X-QQ-mid: xmsmtpt1798266673t6wlygccz
Message-ID: <tencent_350CA49A66EF7A518915855E7A8B9E85CD0A@qq.com>
X-QQ-XMAILINFO: OIgqrORpt0MMBZ9uOs3ApYwg0rWh1B5EAeVmHNGfnqsnSqWRq21Z5GleqzkYgw
	 LaSfrLxqAkpQhwbS7KvtSHp5lMaKnpn5eGopvnD1YDnVJ53sYCnKGGftiFB7E9aSYzUQaQi1HVsM
	 DnExx/C4dEo76VKMGo9TeWxBkLb3WuGMlJqWKew8lxAWCIebDZ33qlP20RUqDAAYftZNNR/4aNAB
	 lsJ7g9Vbhz/rdniFM/7AamVXb65/ieqpnI4K31fUXyIOF00LVyJWdfCUFgbjxtS5fRFeylbZOHVI
	 +FZR3WIQVvDzcmkx19txr2ymHaVoOeAyxpVcy1N1GVoI9yUNIaF8AufJEEvBb1M5n7mtmeAlzubo
	 BdiWjql4eYhmcDNs9EI8ZphzkUnor6+CGTZoGpMghsu85Sz9Bdyg82LWnl7Tw7Y/qEQajp5lJJMl
	 yBoWxHOry1RAM8Lwo8f0Zc8gtFoeGapw0C+JUhq1AT6FI8H8Y1GC7C1YWziz9qGhwF0urqWUvLWu
	 EgUP+TDVo5oVWMCg9LNNlWzPB3UFwBTre0LS6HtDmDHzfNVmqAxC2WtE7vBHq5A7psUW34ujs4Vb
	 opAlJARGsRZErHoh68OA9X0y32MX115K6aHJWONsCWKRnZ9PsMAjrCqa5NtWjpPBbWC1P6Bzbsoz
	 pvV5PxIEj4wrFDqopp/n5LtVyFuP/Rc3VzfZqYJ0SjTUgRL/CSHx9r63F2BqaaqGd0VODE3HHzaI
	 gnx+qnbeJzU3KUDPH7Ek6I1DdPmq5jjF6D7htrUXq3HOCm1n5aK0xCDP1FdbjD3M5YsHmb6sB5td
	 ayocsnOvz6gqggLvr8G/ukGHcnFocbm1BmTcgYwH36I5HNlMFspgYY5OtoTt0P5dOuqz+eleTJm4
	 emUyWKDBBmqSLvh7JHlkRWNGDzidvjhYwyYRzDMBSqZwmbia6WOIrNUBIxRuff5FsqHX5LX4Wvb6
	 3nkRvU0rnzdOje2JwcFBvvz0N5Folvsn/kg55mlt6jkR2jh9x/iiFm4xCGQPa686t1pYJYUI+g/I
	 LNeCNG2fWEpqHJDak9wz6ajbpXck4HQWO3zAM538U5kA2tJK1SF2SElNS+s93y2xWRezd2d9m4FC
	 kfLu2p8xEk5pTLaQOPh535quEQPmTpmMtK+YdLJu+M0NJYNC4=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Yang Zi <2959243019@qq.com>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>,
	linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yang Zi <2959243019@qq.com>
Subject: [PATCH v3] ata: pata_pdc2027x: fix division by zero in pdc_adjust_pll
Date: Sat, 26 Dec 2026 14:31:06 +0800
X-OQ-MSGID: <20261226063106.891727-1-2959243019@qq.com>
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

Move the ratio calculation after the sanity check so the invalid input
is rejected before the ratio is computed.

Fixes: 669a5db411d8 ("[libata] Add a bunch of PATA drivers.")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Yang Zi <2959243019@qq.com>
---
Changes in v3:
- Fix commit message wording.
- Move the ratio calculation right before the ratio check.

Changes in v2:
- Add Fixes tag.
- Collect Reviewed-by from Damien Le Moal.

 drivers/ata/pata_pdc2027x.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/ata/pata_pdc2027x.c b/drivers/ata/pata_pdc2027x.c
index d1d1cfb22e27..a5858aa35dd3 100644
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
@@ -540,6 +540,7 @@ static void pdc_adjust_pll(struct ata_host *host, long pll_clock, unsigned int b
 	 * Calculate the ratio of F, R and OD
 	 * POUT = (F + 2) / (( R + 2) * NO)
 	 */
+	ratio = pout_required / pll_clock_khz;
 	if (ratio < 8600L) { /* 8.6x */
 		/* Using NO = 0x01, R = 0x0D */
 		R = 0x0d;
-- 
2.98.0

