Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243291;
	b=GpAWfol/7bgnBkDogdohMBnz6W+Y2MLSOaPyh/MR4RGRSZMWunUo7Rs7+ZG5U92tm7ux
	 vcHpDYzbUOtkgXeEj2vXfSq5jV4CM/Mx4wBB/s7Lrg4JNkb5uqdr/VPbOAw9RxSFx/kUF
	 YCBp7ybbiXoI8IAcMsoyleJFCWBbdnac9Je7pAHQQrAHZxwF/Hs+rZuKs2wnaUbMzgaXz
	 Bn/KF6qUbO5pw4nP7nD0fyh19ilarhsE/wi8V8fZLAhF6AYQP0yYkHKFNmJQEwmlHSQV6
	 Urztkvb6qLvfkj97XdcpQEl0DR1gcIL5eTZmgKXnrJDoeSJkr0l6TO5GHnl3pP2JuqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243291;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wfNvsJVAA7lKIbwIQc49QK0cq9aiymfCOTsxDlRPOnw=;
	b=Jn0ODzr0G680Df8X5sdlp5IJTkhuhkTiJA4pmi5HmTRLPPwE4c7RBZVMvotap9mHapi3
	 ZF1hOkTrNKVSykl2OthPt6999pbbCD+O8NhO1yPtXQwutq7gERmAHhkPQ2AyTcivFKlW8
	 HnH3+n/jXtiiAJSgY3sFPvNcvW5LWkvORWZuPjVNSLIfpe5UtDJdUha9tVv30jLvjNjEa
	 XVwWbZW44Ywul4fEP9lv5lBuV2SEpzrAdigeocapWufFBj6nbHKh4FPnKymICqhYlgHAq
	 Ntov8gUuuHyAJBhbCwFIVlvp8ChNi+D1JR6Wxi/kzrKlrYfF8B/xfvbHTEiL294f43w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=QCXHBxxo;
	arc=none smtp.remote-ip=203.205.221.164
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com [203.205.221.164])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB5D606A327;
	Mon, 14 Dec 2026 10:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CB5D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=QCXHBxxo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797243262; bh=wfNvsJVAA7lKIbwIQc49QK0cq9aiymfCOTsxDlRPOnw=;
	h=From:To:Cc:Subject:Date;
	b=QCXHBxxohpqvaV4I1h3svniJ0Kkpr0eWcAbv3HsP4CAD9WwQJMItCRdNv84DWnkK6
	 4n1zr6q7nkBXPHongMT6ZlzXRbWk8HV3GTjH5Qp+2yZyn7DY//B8jcm/+dtcEUfEQD
	 1HZPFW0nEbzXWuvWGhl7G41PdvDHEjOu4BM8IofY=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 3891C681; Mon, 14 Dec 2026 18:14:09 +0800
X-QQ-mid: xmsmtpt1797243249twm51nijc
Message-ID: <tencent_D8D371F7755DB58A56A17CF877349216E407@qq.com>
X-QQ-XMAILINFO: OQac6g2KrvnWU22YPhADwfoPYHiZbjUwM+ZCkofHhbRmH1p4Yjcw3MYFSOyuLc
	 /VQW3KUMvfSSmUipHQisidIPu/DJDiB8OcDuLnXstkfrNufqfDDir+GTo7NRRxCszpNUXME9E+yv
	 lZD7FKP9bGzKS41KhyKLzkCz6mUyA6KY8WAk6iWnveCkHJjgOl/o8Q87nQ2Vqqy8JSGKKCfSnZRo
	 csOyegM2j8oVXQdJHe/uZZRdGlIptCR3Bsj+uwonmFov4zUoRvJ+RUDgGLby3JwLpt1Mgr9QQ3lX
	 OF9IPQGv6FOU8jSi/y4eZvXuY57CxlcnByHDKEC6K0u+nCPiUNz+rFZg6gU/TqCAAusA8y6FRROf
	 oWzIGb33WTJm2lvHz1+EDmLGb/mV4UnX2vSZ5o2ZmenFDDBoB/iwPj5q6q+0EVdaoOcqgubl7k5p
	 XwVbnrj6McdO76YLaN93U1dYSn/uBp+7x7vLLKucVCkbC5Z5pDIPZCMX6P49kHBXxqERflsIJKNw
	 EE0vxwcFRAmCEzyu1+VdEyXpf7skwEKoxzIbLyZirGmeQ9UEk9nLV86mSD18DVhnAVblP2NTG5od
	 0kKQs1P9N6Iim2B/CJCgWCWJQLsGTzSbxf/ug17Ymp0aKxnboTHPnsi/xGqwwB0M1VGyWHJJ1PbR
	 vNXrq02ym+B2Ano1jGxqJjs/8YRFBNCHl5oknqB9hZWDV0zDSHTpu2tdjACH9XAWj9VrB9KQIXTn
	 L60tFYsqFFFBkaSC4yKuKKWBIwri8YihMCHKe4u42pSamYBbl+8+QU7psaapPRetJ8M79b1huaTv
	 7Q6GvFTbSU1TvjBreukqKahxUhh7ss/031DLscxyeQW85vpTrtZ3qD0B6JIw4VnBXAbEAIUFqdaR
	 MibGHAtZkaxmKaLGHEFDR3Ybv3Xynhbq1OOGczrqu9P7GmW3AEfIE6t5RuHUY9jk6JuIJled/qnB
	 HjUbkojPxIxZG8GKasAajvOIhG8MwAsSV+SDU29ItF5jpLQCx95mC1HYkcfQM3n9IVYd4MzktKpE
	 bCSA42l5EDGFmuFiDR22uK2IQAUIKxra88ro4lv1QLfqZWKQrjwMI9J80diAS93WclauPNWw==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Jingyi Sun <1045704958@qq.com>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] ata: libata-transport: avoid 32-bit overflow in ata_show_ering()
Date: Mon, 14 Dec 2026 18:14:06 +0800
X-OQ-MSGID: <20261214101406.109326-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In ata_show_ering(), rem is a u32 remainder in [0, HZ - 1] and
NSEC_PER_SEC is 1000000000L. On 32-bit architectures where long is
32 bits, rem * NSEC_PER_SEC overflows 32-bit arithmetic for every
rem >= 5 (95% of timestamps at HZ=100, 98% at HZ=250, and 99.5% at
HZ=1000) before dividing by HZ.

For example, at HZ=100 with rem=50 (0.500000000 s), the wrapped value
prints 027553597 instead of 500000000.

Widen rem to u64 and use div_u64() so the sub-second nanosecond field
is computed accurately on 32-bit architectures.

Fixes: f3f99d37e668 ("ata: fix "ering" sysfs time printing")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/ata/libata-transport.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/ata/libata-transport.c b/drivers/ata/libata-transport.c
index 95862dc34419..a9fae8465201 100644
--- a/drivers/ata/libata-transport.c
+++ b/drivers/ata/libata-transport.c
@@ -394,7 +394,8 @@ static int ata_show_ering(struct ata_ering_entry *ent, void *void_arg)
 	seconds = div_u64_rem(ent->timestamp, HZ, &rem);
 	arg->written += sprintf(arg->buf + arg->written,
 				"[%5llu.%09lu]", seconds,
-				rem * NSEC_PER_SEC / HZ);
+				(unsigned long)div_u64((u64)rem * NSEC_PER_SEC,
+						       HZ));
 	arg->written += get_ata_err_names(ent->err_mask,
 					  arg->buf + arg->written);
 	return 0;
-- 
2.43.0

