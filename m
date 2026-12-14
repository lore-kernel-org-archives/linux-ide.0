Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254012;
	b=1t615ymbOksPze885jZMce7H1aaeLBhd3Omv9xo3+9upIEzuQU1OeCK4D32qMUE6uPAB
	 jj+IED5a3xJpmPiJ+SDIHP/0H2cNd7ZT58Ztq0de/56Hd7g68RuRAtNkHMiJ9D8gqgfdl
	 CSpj19g/JstL+O4Gy2yriDsraE9H0yccTkkJ6NloszFCruV0WVx9lYh0v7JlWXmj4U77t
	 IFH7nhoAqmg2X0ELt58XWSDGPp0Et7RS9TQQt1NaemLhs39Lyd7506dIIVgubnuZVI/UT
	 OiIB07cmu45eZBXjgjTNbQzQ+9KgzJANSUGOtaZV7wG8EwwM2Fty6FtjiIPBB81tvSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254012;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WMeQdJDjFdScaBFrvphIjByUHcLDu9O5GH9OQ7hWH2k=;
	b=Qd0VD+oG1F9KVaLT3wb9SRwvp3FaSBvuS/TMlgmaPzBaH+h8Zv6ez13OaE8RsOdeJTDO
	 gtg+j4MEVNjg0x0qBcv+BpqbqzSCJZxQTlv5Z7j1LJNHIYqlo6S2FKiDs6LIKE1APUV5w
	 pzJJ/z0roLs7NtUavQUfiiDYhhpQhvO+OPnJIXoOVuqV7mI4khvn68IBXx/N1iiEQkye7
	 NalR7YUrhKadqPlm6A+KHS/qQyGfKf8zldCxAr1lEQALDGucpSfAD2IPXnwmYuirjAlB1
	 gI9kq19i1kOa6kaQsrQDDl80H8SsRAtVfJMhdD6Bp23GY4Z/QpOYbFnPr9sZ6Gb9NiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BwpN8s7e;
	arc=none smtp.remote-ip=203.205.221.164
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com [203.205.221.164])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4CC606A327;
	Mon, 14 Dec 2026 13:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A4CC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BwpN8s7e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797254005; bh=WMeQdJDjFdScaBFrvphIjByUHcLDu9O5GH9OQ7hWH2k=;
	h=From:To:Cc:Subject:Date;
	b=BwpN8s7ebKcYtExC4r+YDg3FyKnSxoOiQdNntduJMaqekpa/5iIRiMZg2bRy2iTFa
	 91UfLB8DpPhXtpDL50YpT5W3Wars+WXXJuqAPWyi91ekykCPo4V8ExXDqry80FGdRm
	 05Beu2D3fwYgnpZcSZ0+nW6KLJM6/6IvqymRp4xs=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 351BA62F; Mon, 14 Dec 2026 21:13:17 +0800
X-QQ-mid: xmsmtpt1797253997t5biczw93
Message-ID: <tencent_A897533577555DD70A2D2126783CB4D91607@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9XVGkyX4rN4H53KDLryxX8xQDJxls3Uy9UmqgsYfBxZXSme75Fem
	 4Mk2m0W2MmLWctLkDbDU+myVS2Q+Ay6TTLFEMWvdR9VsBd4lyDPG2FCwixGYPGpbQv2Wvh6rU9gm
	 RaEELMI47c4jgsOVFIiP8xHqSChhgdLmNG1f0oUDutayHyY8btphGF1rCuDAiOSA8zpS9xnQrkAx
	 cRl4ghGhm9NCDgjuQWsHSpRU04wU0NI955dvS7bT1P6gMxCtLVQ8akLraj0hJAYKt403t7XUGyAd
	 tej3Bb1MLAOk6EpkD3S+tDawevY3z421B9lhd6o9wGdsJCmiew3Vqn7Jyk0EGnX1shnHX9C7levm
	 M2QfDnidmnNg2JYx8CbuE8B4POAM6eM4O3DzsZ5pTgM1Qfi98zUzrqKAB7zzXB9O22z0XGjAQt/U
	 Ee2G9h8GubIt0yxxDOPs938JPiPrcIQ6crqOVSl+b0YJEbhmexcDnmjgARKnoxIf1QWbJVjawQ+3
	 qEoN35XetwkAhvBC9c5KkUwFsBSbO3VI7dumstzjNg6JYB+3XfchyBW+Eazv5+fNDHi4hlx+MlhJ
	 Y6xybaKYFIIRz3JLTjC5FKFxU9vqyt+9JIOQLEx80feiwhiPL+NB0E/iDjFZMhK32DXqTcsAanS1
	 3AIcxYTWRayJYfG8NoTFN7CPV05R7WW2w1JixoAr9IoRZ1QIjmzywRt0SyhQCYmnkhlhH20brrO1
	 fqpozhAmHnOEiY3BuNOV0faAHbD/UZGzyrYbp1fj3Ol8RyAlJF82rXFBjyHP9CCEYlw2h3DrzRYd
	 xIbmCmPmY+u+ZqS8HsJMvSVmIg3kyDMOnVItT/wPkJV/UCDokaiec2smZqSnHRo4syiCw7cf5B30
	 M2TyzQeQBT6/YlgVvZbjpNBR+lZ+c/Tn0ozZKT4zbHS89FOkWFDxvTq4Jif6S+AaABOFlNL60Rc+
	 C6mbxQv/u9SAbjQ9s+j21rxFZWCfS+zLTUIDKOolWaMeV62Kt5Y2VndykooL30WmVhpyR/VgaLSZ
	 KdHfiSQyobyE1w+oUzDLK25KbwpazsUbSpaj2YI1F8UsGypudJJhV6YxLTHuGGgeGK4ceuJPQ6x6
	 E/F6PwqukyZP1jhNg=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Jingyi Sun <1045704958@qq.com>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ata: libata-transport: avoid 32-bit overflow in ata_show_ering()
Date: Mon, 14 Dec 2026 21:13:15 +0800
X-OQ-MSGID: <20261214131315.697-1-1045704958@qq.com>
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

Widen rem to u64, use div_u64(), and update the format specifier to
"[%5llu.%09llu]" so the sub-second nanosecond field is computed and
printed accurately on 32-bit architectures.

Fixes: f3f99d37e668 ("ata: fix "ering" sysfs time printing")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
Changes in v2:
- Change format specifier to "[%5llu.%09llu]" and drop the
  (unsigned long) cast as suggested by Damien Le Moal.

 drivers/ata/libata-transport.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ata/libata-transport.c b/drivers/ata/libata-transport.c
index 95862dc34419..368d98ce5be1 100644
--- a/drivers/ata/libata-transport.c
+++ b/drivers/ata/libata-transport.c
@@ -393,8 +393,8 @@ static int ata_show_ering(struct ata_ering_entry *ent, void *void_arg)
 
 	seconds = div_u64_rem(ent->timestamp, HZ, &rem);
 	arg->written += sprintf(arg->buf + arg->written,
-				"[%5llu.%09lu]", seconds,
-				rem * NSEC_PER_SEC / HZ);
+				"[%5llu.%09llu]", seconds,
+				div_u64((u64)rem * NSEC_PER_SEC, HZ));
 	arg->written += get_ata_err_names(ent->err_mask,
 					  arg->buf + arg->written);
 	return 0;
-- 
2.43.0

