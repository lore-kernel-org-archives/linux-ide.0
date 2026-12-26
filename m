Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265878;
	b=Yad/Hvl9qbaQpTgyQp6aSjp5wQUlB8+YQBQNiwtkdu/HyS92eeVAGP36QvxSBDuCoKfH
	 pm8EosTK51eS7x9iUtz7AoNZS00hthYersdsgsoe2m08wM4AIeiotYGyBObvTf8j9+nIc
	 Sn6G06zPLZk4RDtug8v42qxysD4+9rToIWdeVsEvN3l20p2uXglmmk0QbnYrHVOs71A7H
	 TYOY/KvukGGzwz+TJ7zWoOJCl1yEjbn7ZTOdYVv3j9P+qz2JUkIu63/i3eitFQwFgdzJh
	 AyUrNa+GK7ixeh44FS6t8Orky18o/0dVLQ5Bdt22dlDaRZa5ZNgUo3M5MdFTleNtq/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265878;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZBJluYu6gBAhQE3xg2aNwvPN2CgFfhht25pwRNYVMfU=;
	b=xN99Ce8TnG5IuNuWkHEJcUpQYlE+cr5qCxK1it/0ZhTDPEgIXfyBf70BkAuSc+tHaepW
	 sV8D3FauaK2TO0utCAiwAbjpQShC3L+LMUVimw+FW1bPtpyDyUfNmxwyUEpvvQ5BWYVDO
	 iF6OQfIbR4SyiE4A9yusrfh7NxcZEi+vxU2Su53RoQQ4Ie9oGZAdXSBcMlzUkxDDOI6hX
	 UPu4dE1ysIiRwetbBwldDhT15wJMvZGpvG3FuqZXT3xDdbqGKg1/qkK1Fk5VYv3eTbe4I
	 Qhg0gAL2vWmPFqh0ZjFXWUp2grksO21L22xwXZihwb9SM+cPd8RVr4maVyKb2W43/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NslX/Mm7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7D5606A31A;
	Sat, 26 Dec 2026 06:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NslX/Mm7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27B4A1F000DA;
	Sat, 26 Dec 2026 06:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798265877;
	bh=ZBJluYu6gBAhQE3xg2aNwvPN2CgFfhht25pwRNYVMfU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NslX/Mm790JVwHYt/QnIhxjbv6VgEO57V0usCd2FlUz20rquSEjsB1Bt1G7r3ec+k
	 DsTHd4/68KBxjzEbw6iq8p7Z9DC9SvikwZ/OR9v5k/Ic/N2rpjeKBxonoBMnbCh5f4
	 4JjEQiw0k+n6m5CBWSj6ZJOTRogNrESRD+AOGVgfm4yxaMO9DKcK5fmJBKoxRWakVp
	 h2j33gZQmmmb9QzdodEBKOitnJOnfI6Oq8ltRbjrUOhx1bm7KLKAb9DTATSosEwldj
	 95dRYoRUDr2E52499wUnZUeYd4xRELD+jX4UnV/jii3yguhAIYr67C6gXTpHCbxfJz
	 PEdKgu9srru8Q==
Message-ID: <6614ed96-d321-4447-afff-37e58f82369f@kernel.org>
Date: Sat, 26 Dec 2026 15:17:55 +0900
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
Subject: Re: [PATCH v2] ata: pata_pdc2027x: fix division by zero in
 pdc_adjust_pll
To: Yang Zi <2959243019@qq.com>
Cc: Niklas Cassel <cassel@kernel.org>, linux-ide@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <tencent_70F833E919DE54BCEC23AF3DB188D0306F07@qq.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <tencent_70F833E919DE54BCEC23AF3DB188D0306F07@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 14:59, Yang Zi wrote:
> pdc_adjust_pll() divides pout_required by pll_clock_khz before checking
> that pll_clock_khz is within the valid range. If the PLL input clock is
> less than 1000 Hz, pll_clock_khz is 0 and the division triggers a
> divide-by-zero error.
> 
> Move the sanity check ahead of the division so the invalid input is
> rejected before the ratio is computed.

Hmmm... The patch does the opposite: it moves the calculation *after* the sanity
check. Please correct this sentence. Also, moving the calculation to the middle
of the function is odd. Please move it right before the ratio is actually
checked, i.e.:

	/*
	 * Calculate the ratio of F, R and OD
	 * POUT = (F + 2) / (( R + 2) * NO)
	 */
	ratio = pout_required / pll_clock_khz;
	if (ratio < 8600L) { /* 8.6x */

Other than that, the patch still looks good.

> 
> Fixes: 669a5db411d8 ("[libata] Add a bunch of PATA drivers.")
> Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
> Signed-off-by: Yang Zi <2959243019@qq.com>
> ---
> Changes in v2:
> - Add Fixes tag.
> - Collect Reviewed-by from Damien Le Moal.
> 
>  drivers/ata/pata_pdc2027x.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/ata/pata_pdc2027x.c b/drivers/ata/pata_pdc2027x.c
> index d1d1cfb22e27..c4cff4eafbe8 100644
> --- a/drivers/ata/pata_pdc2027x.c
> +++ b/drivers/ata/pata_pdc2027x.c
> @@ -517,7 +517,7 @@ static void pdc_adjust_pll(struct ata_host *host, long pll_clock, unsigned int b
>  	u16 pll_ctl;
>  	long pll_clock_khz = pll_clock / 1000;
>  	long pout_required = board_idx? PDC_133_MHZ:PDC_100_MHZ;
> -	long ratio = pout_required / pll_clock_khz;
> +	long ratio;
>  	int F, R;
>  
>  	/* Sanity check */
> @@ -527,6 +527,8 @@ static void pdc_adjust_pll(struct ata_host *host, long pll_clock, unsigned int b
>  		return;
>  	}
>  
> +	ratio = pout_required / pll_clock_khz;
> +
>  	dev_dbg(host->dev, "pout_required is %ld\n", pout_required);
>  
>  	/* Show the current clock value of PLL control register


-- 
Damien Le Moal
Western Digital Research
