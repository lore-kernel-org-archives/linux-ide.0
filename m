Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989967;
	b=JqfLdx8VE0+e3BwiW5U8lVsl4wVDdx4tdrXR+tvXiK2Wwt3mUMTk8IrFKDsmiKKq6YCS
	 uFX+mQA2aEqm3b8QPWNAY09o6ce5qJpbes06DUEeSnqhdHsKd5EDdHH668wd/OrnrYMKB
	 O2L0ctLPOJtEhr2MmBB7+d/1ff4/LKTpiaKtiGasTnRjt7NYXx/7NIm4AVzURw+p0OlrZ
	 0wRgEOHQ31YS0KgIRwiq/Uf8kdqxT4ZInpsSiCVSKUp3OXoK0CVSXJRunovpxevuqoKeI
	 7iwuRRcJY907IPEI4El6Yv2K0W1W9uiKRyPLmC8MlvGZ/1og2i6oab34fHyKYGlCCFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cdG35/b+QnQZkDDYdZw8LOb50yTVufIIZtB6cKbJhcI=;
	b=We9KuVZzEr6wUuBLU4iKc/MHRGFX5m+i0MEJTPs21cp8D4LLLO9pYcDW6nPyZIjb2k/u
	 uASJBw7cSogavfhZ396vLbBFp/l3R9yDPFQec/HsfoKxCIRqQqmNzGxRD02//Mzdpm/RO
	 djVjvapcbb7uD3iD8BZzIhVYT0MCWLfAUXags7IlAqEHyyhorK7MSPffLaee5NuXUgw4/
	 gxRh3HoTuECEht+8Y4y+krCB7a+R0XjikEHy9OaJKvuAh4LoM5chVUwGmUTMdwLzRcth9
	 1la5QKI9khHT6POUn+xwBq0B4DPx6OwK7U06Peqi8oFs6Yl6ITkwNbgedUdVJXqGsSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLJt+BnP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CF2606A31A
	for <linux-ide@vger.kernel.org>; Fri, 11 Dec 2026 11:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLJt+BnP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D33AA1F0092B;
	Fri, 11 Dec 2026 11:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989967;
	bh=cdG35/b+QnQZkDDYdZw8LOb50yTVufIIZtB6cKbJhcI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cLJt+BnPwjw4j1bQ5/geHn3a2i9uY9GCyPr5XXm6fW2ExooLWNsdb97jbUYP+qxsu
	 luZvsiJ+brMUUNZ5YoRUJImpwhBIUY5fAeSO2mHjqYteQn0ALGRHWJdASbC8QDAbDN
	 JKBXj+EzQOOvCXb0dgNYNUQoXQj3DcTWiD9yC18GUjHIuFJb5HS0lBycf9I9Dl+pbc
	 FWr+Vj6HvDL3l48I8XOGhozKWMpUbthKZht53kH0jiFanB1duouaz7UXJD3bES/VYu
	 3YBtKfZl4FCyJFRUHxmUzxUdpRHVsC7j9QtoO1FegUrqj7/XJZxa8zsJ7pBGhPxYuZ
	 YayUnhi1P9sMQ==
Message-ID: <sashiko-outbox-263309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/9] ata: ahci_st: Resume host if asserting power-down
 fails during suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>
Cc: linux-ide@vger.kernel.org, dlemoal@kernel.org, cassel@kernel.org
In-Reply-To: <20261211114020.3542807-9-lee@kernel.org>
References: <20261211114020.3542807-1-lee@kernel.org>
 <20261211114020.3542807-9-lee@kernel.org>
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
Date: Fri, 11 Dec 2026 11:52:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ata: ahci_st: st_ahci_suspend() resumes host with pwr-dwn bit
  still asserted
--

commit 91dfba680640b24657e25fce15e15e12ec2ff155
Author: Lee Jones <lee@kernel.org>

ata: ahci_st: Resume host if asserting power-down fails during suspend

This commit calls ahci_platform_resume_host() in st_ahci_suspend() when
st_ahci_assert_pwrdwn() fails, so the host is not left suspended if
suspend aborts.

> diff --git a/drivers/ata/ahci_st.c b/drivers/ata/ahci_st.c
> index 7192769311f4c..2b585f81c4d72 100644
> --- a/drivers/ata/ahci_st.c
> +++ b/drivers/ata/ahci_st.c
> @@ -198,8 +198,10 @@ static int st_ahci_suspend(struct device *dev)
>  		return err;
> =20
>  	err =3D st_ahci_assert_pwrdwn(hpriv, dev);
> -	if (err)
> +	if (err) {
> +		ahci_platform_resume_host(dev);
>  		return err;
> +	}

[Severity: Medium]
Should this deassert drv_data->pwr before calling
ahci_platform_resume_host()?

On STiH407, st_ahci_assert_pwrdwn() calls reset_control_assert() via
syscfg_reset_program_hw(), which writes the power-down bit before polling
the ack bit and returns -ETIMEDOUT without clearing it:

drivers/reset/sti/reset-syscfg.c:syscfg_reset_program_hw() {
    ...
	err =3D regmap_field_write(ch->reset, ctrl_val);
	if (err)
		return err;

	if (ch->ack) {
		u32 ack_val;

		err =3D regmap_field_read_poll_timeout(ch->ack, ack_val, (ack_val =3D=3D =
ctrl_val),
						     100, USEC_PER_SEC);
		if (err)
			return err;
	}
    ...
}

ahci_platform_resume_host() then resets and reinitializes the controller
with power-down still asserted.  Since st_ahci_suspend() returns an error,
st_ahci_resume() never runs to clear it, so ahci_reset_controller() can
fail with -EIO or the controller can power down later and remain unusable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211114020.3542=
807-1-lee@kernel.org?part=3D8
