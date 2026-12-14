Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225537;
	b=lwvvJmBtxjOwU57oz3LnbHLDwIppTrBa5pBW2+f4MkM+lYbOFy6985G43rWmKeDc8hmK
	 InbLH/8xmLC0DWR5UVMUr47HqK+n84m+B2mEX5isybZ8AZtTWsmIL8WsiJHj9OzqMd7Km
	 DAqiYRZI7rCpM5gWvlZ5OHafBibY3UmCf5b/PMv0QjD2XycwY2io7nfzbK6JukX2nPEHQ
	 b+1O6DQDWjcU2r/cSs0B4HtM7uiIPGo4Gqomk6G/OlJW6g3fUbPIG+PHgSzsgmy5Rigsf
	 hwkZw6+VZIzTeTf7BOESCu4x/tTtfqpJ/6L47ZMN1g1f5oH/mqi6rh0vkvz6NuCC7RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225537;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=I8nKDvdUYi5oQDC4eCQoOiK59qY6WBo/VAnXoRkdoKc=;
	b=eD1Ulnbeby+A85FgVFwbPBEKx8HmSoTf5iTJ2rL7izc8Pq4g/cRfGg6ydAz1JS8urZp5
	 1g1EHxpLUPXZCYrS+Oqu82mFhELnKAces16f0YRb1/3wN8As54BRNv8NFgpgduDIXDT60
	 PrTIJWPNarArGzb9XmfwmC6vDAcH6Ov7XIzCNfEWp7QfLH3Lw5jO6CYxWBMzYXaqy+Pbb
	 O6LieKzCue0i65vvIyhFau/OfdZWwQhQHmIypzd+DFCSvsg1+TtS25H7TGUwdBHlVfzE+
	 MvnxfErvNNSGd71tXYKwFOlSCyA6ezVTwnz0Kg4a1ZOQG5asYm3VFxFku0ceQEYjlnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aN5TRKM9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3156E606A31D;
	Mon, 14 Dec 2026 05:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aN5TRKM9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB8ED1F01563;
	Mon, 14 Dec 2026 05:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797225537;
	bh=I8nKDvdUYi5oQDC4eCQoOiK59qY6WBo/VAnXoRkdoKc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=aN5TRKM9rtCGN+KLkDu+uOnLWrTUAOz3qcFFUfC/x+30PVgnTbcLd/isssqwvJE+g
	 o3SI1HGjw1o/JCQ0U66B9d94Ftm8nPYTJSvVTO/rcxq0IucJUFrKpo6VGB0VnmRW4N
	 pAbJKtSUrBklzGEtiXihM/xpauHUH3s/TXhKjfcDDYMD0QoOe4y0fXKECPRPeRCqQA
	 hUDGsK8Nx6osNEQ51mPB70VQaFg+VvwlSGdYevAR0hJDfLcpgEDXdQd0QbnMs2sGwt
	 GqD3XJ9VUGLaUfu6EAqZl2Sw1jvTpu09//fuHbuJ7N8oupfsYhfZJNF8FkZVEz7uyu
	 u2hcbdMMpCNDA==
Message-ID: <258fec29-ee45-4a02-b57a-4ec9e554aaa4@kernel.org>
Date: Mon, 14 Dec 2026 14:18:54 +0900
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/9] ata: pata_atiixp: Compare PIO mode index against
 wanted_pio
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Niklas Cassel <cassel@kernel.org>, ATI Inc <hyu@ati.com>,
 Jeff Garzik <jeff@garzik.org>, linux-ide@vger.kernel.org
References: <20261211114020.3542807-1-lee@kernel.org>
 <20261211114020.3542807-7-lee@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211114020.3542807-7-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 20:40, Lee Jones wrote:
> In atiixp_set_dmamode(), wanted_pio is a raw PIO mode index (0, 3, or
> 4), whereas adev->pio_mode stores an XFER_PIO_* constant offset by
> XFER_PIO_0.  Comparing them directly is always true and needlessly
> reprograms PIO timings on every DMA setup.
> 
> Subtract XFER_PIO_0 from adev->pio_mode before comparing with
> wanted_pio, matching atiixp_set_piomode().
> 
> Fixes: 669a5db411d8 ("[libata] Add a bunch of PATA drivers.")
> Closes: https://sashiko.dev/#/bug/linux-a0c20819-a4f9-42af-a06f-e7d4e643779b
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> Cc: Damien Le Moal <dlemoal@kernel.org>
> Cc: Niklas Cassel <cassel@kernel.org>
> Cc: ATI Inc <hyu@ati.com>
> Cc: Jeff Garzik <jeff@garzik.org>
> Cc: linux-ide@vger.kernel.org
> 
>  drivers/ata/pata_atiixp.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/ata/pata_atiixp.c b/drivers/ata/pata_atiixp.c
> index 4c612f9543f6..a9eda86aa3e6 100644
> --- a/drivers/ata/pata_atiixp.c
> +++ b/drivers/ata/pata_atiixp.c
> @@ -193,7 +193,7 @@ static void atiixp_set_dmamode(struct ata_port *ap, struct ata_device *adev)
>  		wanted_pio = 0;
>  	else BUG();
>  
> -	if (adev->pio_mode != wanted_pio)
> +	if (adev->pio_mode - XFER_PIO_0 != wanted_pio)

I would prefer:

	if (adev->pio_mode != XFER_PIO_0 + wanted_pio)

As that matchees the description of pio_mode being a value starting from
XFER_PIO_0. Any objection?

>  		atiixp_set_pio_timing(ap, adev, wanted_pio);
>  	spin_unlock_irqrestore(&atiixp_lock, flags);
>  }


-- 
Damien Le Moal
Western Digital Research
