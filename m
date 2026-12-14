Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245563;
	b=lurKORn+wpOy5lDJrW4SytT5SmLoockajHv9JaRHaVMaluFLq1czi+mXHvGPwqrrmenD
	 9VOtXil1jYtZmZVZZht6Ogl0jTy61V0+zSu4wldH4DUbs4SrbbfomCcej72SVKYIMvH1S
	 2aPe1bybt+JJ2BGiJa/5HgQq1CT8JuBvabxbaVReOf4PWkNZX3mQPmpYZlqKMRAfO9zRV
	 GWO0PIfTKScwdyOS2WiDaDEJDo6DX9/An4X9Vs0Ma9sWi3GDmsaYIrtZDPBeP5FSa7Poh
	 vzJaCt0iRpFESn2xPqLjg4in9X25VIKYFLB0DE/nXtdcMsHSMFIp4JFYLLx+5kuof2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245563;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pCGND7/+wTml2lbenhGjFkvwr4Ad0+PwKVimHlcHZUU=;
	b=e1tQDmInutPwW8IYeAM2lAcVECmXXv39ib9Jv/ziffzzUirdM5niiz03jrw40KjwdstY
	 LZD/rHBKALyiatHBeNwqmS2/aJKgE0IPYOmvr83dnmB+SLr4UzJ07hRU3xNfQntzgh0uW
	 WWqNI/nvNvBf719hUh6cP7gk1PYA8QvWWVM1okXHJshz5MTDMGs4rLuN3OkOtZHqcXQn8
	 idQcMVN9jA0Ux9tgzxFPNZ49z1IelaCA6TpPyOteCt2RzB/j72GSzzUnxJ2hctISK8y/V
	 qlXeJE7TLuuQlQ6vITCeA7cMqlHhUUy5GqvFwNwu7errdqbhNisKeB8N3UTAupZ1Uiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iY3tG0Zi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D88606A31D;
	Mon, 14 Dec 2026 10:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iY3tG0Zi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0391A1F00936;
	Mon, 14 Dec 2026 10:52:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245563;
	bh=pCGND7/+wTml2lbenhGjFkvwr4Ad0+PwKVimHlcHZUU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iY3tG0ZiKhx9V/6ngFawq/wXLMw2A2W6mEdvvavAVdGqehRPOrEZMusIUnGk0wl+9
	 GQKhKtySIIB1MEfFkeGzT32n1x6dvmlZL3VpApA1zI1wJ2Bnb73TZhUM1/8xp9xKAw
	 /2Or9jv/H3F72uC8MGEnAwqEqU4RMzUPjLdxMGhOHz2hFhGujNrLFMvIzfPNhWIEiq
	 hsl9T3V1U3ic2rwPhuuJUSRnEa58M63zt1V8QD697lm/moknVMR9njq6hArewWd0W/
	 U6nxDFnsapgIgS96THh3eWfSaS8wQrQcLAFSooVUMELNkWxuCHfuMa0/NCtjzYv3BB
	 s7H0n/JNYGdZw==
Date: Mon, 14 Dec 2026 10:52:39 +0000
From: Lee Jones <lee@kernel.org>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Niklas Cassel <cassel@kernel.org>, ATI Inc <hyu@ati.com>,
	Jeff Garzik <jeff@garzik.org>, linux-ide@vger.kernel.org
Subject: Re: [PATCH 6/9] ata: pata_atiixp: Compare PIO mode index against
 wanted_pio
Message-ID: <20261214105239.GF4353@kernel.org>
References: <20261211114020.3542807-1-lee@kernel.org>
 <20261211114020.3542807-7-lee@kernel.org>
 <258fec29-ee45-4a02-b57a-4ec9e554aaa4@kernel.org>
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <258fec29-ee45-4a02-b57a-4ec9e554aaa4@kernel.org>

On Mon, 14 Dec 2026, Damien Le Moal wrote:

> On 12/11/26 20:40, Lee Jones wrote:
> > In atiixp_set_dmamode(), wanted_pio is a raw PIO mode index (0, 3, or
> > 4), whereas adev->pio_mode stores an XFER_PIO_* constant offset by
> > XFER_PIO_0.  Comparing them directly is always true and needlessly
> > reprograms PIO timings on every DMA setup.
> > 
> > Subtract XFER_PIO_0 from adev->pio_mode before comparing with
> > wanted_pio, matching atiixp_set_piomode().
> > 
> > Fixes: 669a5db411d8 ("[libata] Add a bunch of PATA drivers.")
> > Closes: https://sashiko.dev/#/bug/linux-a0c20819-a4f9-42af-a06f-e7d4e643779b
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> > Cc: Damien Le Moal <dlemoal@kernel.org>
> > Cc: Niklas Cassel <cassel@kernel.org>
> > Cc: ATI Inc <hyu@ati.com>
> > Cc: Jeff Garzik <jeff@garzik.org>
> > Cc: linux-ide@vger.kernel.org
> > 
> >  drivers/ata/pata_atiixp.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/drivers/ata/pata_atiixp.c b/drivers/ata/pata_atiixp.c
> > index 4c612f9543f6..a9eda86aa3e6 100644
> > --- a/drivers/ata/pata_atiixp.c
> > +++ b/drivers/ata/pata_atiixp.c
> > @@ -193,7 +193,7 @@ static void atiixp_set_dmamode(struct ata_port *ap, struct ata_device *adev)
> >  		wanted_pio = 0;
> >  	else BUG();
> >  
> > -	if (adev->pio_mode != wanted_pio)
> > +	if (adev->pio_mode - XFER_PIO_0 != wanted_pio)
> 
> I would prefer:
> 
> 	if (adev->pio_mode != XFER_PIO_0 + wanted_pio)
> 
> As that matchees the description of pio_mode being a value starting from
> XFER_PIO_0. Any objection?

Thank you.  I will look into both of your suggestions.

-- 
Lee Jones
