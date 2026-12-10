Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894216;
	b=gC+Woexsnk8JUgfekK6NKDOFRTy3HEljYij8bqK91SRag4RVheMJAGwYsqWYR9BOMWLd
	 vOLPaI3y7uHsPIt7RPmX2Ey9iRUophZ9nxA6n15dXP4KF7SjH9yEwz4GwlPBfpSOXYHO5
	 gFEFbgSRN5NKzbVTIuvhCaBm7MXa6RbuWUeLyf3DcbC+nHx7ETPneF6VSvHfPE3RnJb7H
	 ZC2uli8l48guXKYNuLAFjaJemamWNY9XGrwu/WRmjBDwx+R2GBhqqdAs4TqEx617jGVgh
	 NSQi2rvcWbWO1ftw89j6ryE1P3XC7J7j/t5mD6EmJvAq0SFJTB/gwOrY5rAU5ZvMyqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cr/pfxvDWtx9qDKo7+cWtpLyfAtfYmUH+VYznnHxPWA=;
	b=KNAJAyT6Y76d3pGdW3ecZeMoOU9VNsY95qRON8BQN2TgpvDkBfe30Z12q9re5Mi8vA3U
	 AwSsMnfV/VSSRbZxzAeym4QVYj9VOO5aIUCj7YRYQeTVT15Acpi/jH/RLNwvOaiLw7b4S
	 K+tN3l92+KJgtON2268vMwXlUbElJ/elaHaCNy55CvUIRFQ0dvEO87Lmrz+9lakeji+sy
	 yyfsrD3HWpeooYX+qeIt5Woingjr9ioDquwuH5itrfX9nZVLCojnBD5bfXF+Ys2e4ScFY
	 Lk2lM6fsvlfxKejFfsCFFZ38VT26wQe/YJcZ78pvCNsFVU5HCYEerUwBxFwVFv8Z8vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFAVdVWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E9C606A31A
	for <linux-ide@vger.kernel.org>; Thu, 10 Dec 2026 09:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFAVdVWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317321F00936;
	Thu, 10 Dec 2026 09:16:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894216;
	bh=cr/pfxvDWtx9qDKo7+cWtpLyfAtfYmUH+VYznnHxPWA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JFAVdVWic6qEAbA/DTAI0HpM4arFa8aQQw4/M0Te4eANWwQsHI0/oKiyG62M3szd+
	 i5/N8/Tdlw0/0cQWJrYcfku7goHPZ+8sZtms1gU2PvfLDVmLeCWhtv1qcOPVJYDbCr
	 o0swjnOWcz90EyhcOOhQvwmEYhNLVcQcppT6aX7Lp0l9SeeLT0z5c3liTvUAUGNLm6
	 hRicgCY29icvb3gWgrMKhL9Ff/OAZuvIzv4LJKMACNiefI0rf0VS8GV1NWINICcLRw
	 U8751Hsz46G433rjhcxYaF/76ftMjPUf0Hy7OqAiZ01tbCtfTXkK1OHwjGOtseO/cT
	 gW5grbk+yhvfw==
Message-ID: <sashiko-outbox-260648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ata: cleanup struct ata_queued_cmd
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Antipov" <dmantipov@yandex.ru>
Cc: linux-ide@vger.kernel.org, dlemoal@kernel.org, cassel@kernel.org
In-Reply-To: <20261210090808.1941569-1-dmantipov@yandex.ru>
References: <20261210090808.1941569-1-dmantipov@yandex.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:16:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ata: pata_macio: format mismatch for qc->flags in
  pata_macio_qc_prep()
--

commit de00042146be2125a68c93b9b79fc1ef22b0f457
Author: Dmitry Antipov <dmantipov@yandex.ru>

ata: cleanup struct ata_queued_cmd

This commit removes the unused sgent field from struct ata_queued_cmd and
narrows its flags member from unsigned long to unsigned int.

> diff --git a/include/linux/libata.h b/include/linux/libata.h
> index 3bd74d79f8126..ecca919859d2f 100644
> --- a/include/linux/libata.h
> +++ b/include/linux/libata.h
> @@ -654,7 +654,7 @@ struct ata_queued_cmd {
>  	struct ata_taskfile	tf;
>  	u8			cdb[ATAPI_CDB_LEN];
> =20
> -	unsigned long		flags;		/* ATA_QCFLAG_xxx */
> +	unsigned int		flags;		/* ATA_QCFLAG_xxx */
>  	unsigned int		tag;		/* libata core tag */
>  	unsigned int		hw_tag;		/* driver tag */
>  	unsigned int		n_elem;

[Severity: Medium]
Does narrowing qc->flags to unsigned int break the format specifier in
pata_macio_qc_prep()?

drivers/ata/pata_macio.c:pata_macio_qc_prep() {
	...
	dev_dbgdma(priv->dev, "%s: qc %p flags %lx, write %d dev %d\n",
		   __func__, qc, qc->flags, write, qc->dev->devno);
	...
}

Because dev_dbgdma() expands to an if (0) dev_printk() call even when
DEBUG_DMA is undefined, format checking is always active.  On PowerPC
builds with CONFIG_PATA_MACIO enabled, passing unsigned int to %lx causes
a -Wformat warning and fails the build under CONFIG_WERROR=3Dy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210090808.1941=
569-1-dmantipov@yandex.ru?part=3D1
