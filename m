Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225845;
	b=FzKOxga+eBL/luzDWNKrMdyvcFManVWL1JbQfW8dJtNSA1SwDoLkeXhqd4RqW4Wi41xl
	 YEmkr06qYh3xTxaO5sysE6r1aphulVuCZzeLt/Ty17kaaWAv5WnTKP+qJ3+2CCJOE/A5e
	 QZPlGJzUT+dN0em1giW8TvbFvn8cyZ1eN8i00XYGXL29YzPji1xgYDGi5XDZKsVmn/XBK
	 Im+Gt6anMhD24drfNEnkq5DTQKCtVAR9Hoo2eTJT75w/yrSbFl1er+QcwCf1l0a9X1PDK
	 F4Iw8nJQ/WFTlG/m+KFHkUgjaZsBREElS3ljvrQiycindslClh3LLEZK5TU4v23Zs8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225845;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BF72Sm07dhBlVaXzWdCU5GKMqkjPSeYCfxCKGaj0rGw=;
	b=fPFg/8vmv/CDBy0W6jApzFVgct1iD0YbjIgBJITZiLOKH3ay5SBOqFNttUxsmGjBUAtE
	 nngvDb6bwh6VYrFS1jfnpGXKohpifKLNscw5VQNTTgjN9EKz+9MyDhfZ8Sgsx7R64bcwD
	 rKbyNw+73SnwIrU5Ve+Hk+LmYAe8912qFiwTQMeHo1zc7vOPkQj5+e1oWEjROA2SxstnS
	 sanQ1AemQsgMGCq53T2wZuKHThLuIVRKeHzQXFsrnNUs05QRI2e6fq4XQlzdQWDHI7s/7
	 cLq+1f4rXp11Mdi+a8Oh+tEghjdqRL1nXetmSBkI4WQK6WeOss+idB6UIGfxLDPx2Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwtCZ9T8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE3A606A31D;
	Mon, 14 Dec 2026 05:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwtCZ9T8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A24E91F00936;
	Mon, 14 Dec 2026 05:24:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797225844;
	bh=BF72Sm07dhBlVaXzWdCU5GKMqkjPSeYCfxCKGaj0rGw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=SwtCZ9T8Tttlv2q4ZOUz63Xqu8r8baUq4JmmRwEtQjmsyxAaLOBPUuDj8WQtElUUT
	 5bh4uytRDLRMywdG4jT37fCIVTgwlY7LBP7X6K4oX4knLRKIEWLJOrF3R7sZ/z11Oq
	 Yo4Qi0wZIKUw3tkrwDluU6VvMllIky4hvXGZEIptJnpO2NNsJxH3vdiOj0EXM5SO/S
	 a9jLvzVK2ki9vKlm+hlfre1OeubKz8TRepcCNDSvbvSYChYQ1OVo9dtsJp4RKjU4HB
	 EN6FPedrL0ButYFnXM7ePAxPY2RyGMkMFsCrtNGQSFwebSPR8x9NxsPby9ob9WvQm3
	 NFQUoq7KbSXUg==
Message-ID: <fee1fc89-ad4b-4d43-ac00-d692dd64caf7@kernel.org>
Date: Mon, 14 Dec 2026 14:24:02 +0900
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
Subject: Re: [PATCH 9/9] ata: libata-core: Iterate all matching libata.force
 entries per device
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Niklas Cassel <cassel@kernel.org>, "Martin K. Petersen" <mkp@kernel.org>,
 linux-ide@vger.kernel.org
References: <20261211114020.3542807-1-lee@kernel.org>
 <20261211114020.3542807-10-lee@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211114020.3542807-10-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 20:40, Lee Jones wrote:
> ata_force_get_fe_for_dev() returns only the first ata_force_tbl entry
> matching a device's port and device number.  When multiple
> comma-separated libata.force parameters apply to the same device,
> ata_force_quirks() and ata_dev_get_max_sec_quirk_value() inspect only
> the first entry and silently ignore all subsequent quirk or max_sec
> overrides.
> 
> Pass an index cursor to ata_force_get_fe_for_dev() so callers iterate
> through every matching entry in ata_force_tbl.
> 
> Fixes: 873abd72b8b5 ("ata: libata: Add ata_force_get_fe_for_dev() helper")
> Closes: https://sashiko.dev/#/bug/linux-1748ca30-c90a-4890-b35b-2e821c01dd90
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> Cc: Damien Le Moal <dlemoal@kernel.org>
> Cc: Niklas Cassel <cassel@kernel.org>
> Cc: "Martin K. Petersen" <mkp@kernel.org>
> Cc: linux-ide@vger.kernel.org
> 
>  drivers/ata/libata-core.c | 41 +++++++++++++++++++++++----------------
>  1 file changed, 24 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
> index 6e5d8b0061cf..ff3289c9fba9 100644
> --- a/drivers/ata/libata-core.c
> +++ b/drivers/ata/libata-core.c
> @@ -488,19 +488,18 @@ static void ata_force_xfermask(struct ata_device *dev)
>  }
>  
>  static const struct ata_force_ent *
> -ata_force_get_fe_for_dev(struct ata_device *dev)
> +ata_force_get_fe_for_dev(struct ata_device *dev, int *idx)
>  {
>  	const struct ata_force_ent *fe;
>  	int devno = dev->link->pmp + dev->devno;
>  	int alt_devno = devno;
> -	int i;
>  
>  	/* allow n.15/16 for devices attached to host port */
>  	if (ata_is_host_link(dev->link))
>  		alt_devno += 15;
>  
> -	for (i = 0; i < ata_force_tbl_size; i++) {
> -		fe = &ata_force_tbl[i];
> +	for (; *idx < ata_force_tbl_size; (*idx)++) {
> +		fe = &ata_force_tbl[*idx];
>  		if (fe->port != -1 && fe->port != dev->link->ap->print_id)
>  			continue;
>  
> @@ -508,6 +507,7 @@ ata_force_get_fe_for_dev(struct ata_device *dev)
>  		    fe->device != alt_devno)
>  			continue;
>  
> +		(*idx)++;
>  		return fe;
>  	}
>  
> @@ -527,19 +527,19 @@ ata_force_get_fe_for_dev(struct ata_device *dev)
>   */
>  static void ata_force_quirks(struct ata_device *dev)
>  {
> -	const struct ata_force_ent *fe = ata_force_get_fe_for_dev(dev);
> +	const struct ata_force_ent *fe;
> +	int idx = 0;
>  
> -	if (!fe)
> -		return;
> +	while ((fe = ata_force_get_fe_for_dev(dev, &idx))) {
> +		if (!(~dev->quirks & fe->param.quirk_on) &&
> +		    !(dev->quirks & fe->param.quirk_off))
> +			continue;
>  
> -	if (!(~dev->quirks & fe->param.quirk_on) &&
> -	    !(dev->quirks & fe->param.quirk_off))
> -		return;
> +		dev->quirks |= fe->param.quirk_on;
> +		dev->quirks &= ~fe->param.quirk_off;
>  
> -	dev->quirks |= fe->param.quirk_on;
> -	dev->quirks &= ~fe->param.quirk_off;
> -
> -	ata_dev_notice(dev, "FORCE: modified (%s)\n", fe->param.name);
> +		ata_dev_notice(dev, "FORCE: modified (%s)\n", fe->param.name);
> +	}
>  }
>  #else
>  static inline void ata_force_pflags(struct ata_port *ap) { }
> @@ -4559,9 +4559,16 @@ static u64 ata_dev_get_max_sec_quirk_value(struct ata_device *dev)
>  	u64 val = 0;
>  
>  #ifdef CONFIG_ATA_FORCE
> -	const struct ata_force_ent *fe = ata_force_get_fe_for_dev(dev);
> -	if (fe && (fe->param.quirk_on & ATA_QUIRK_MAX_SEC) && fe->param.value)
> -		val = fe->param.value;
> +	{
> +		const struct ata_force_ent *fe;
> +		int idx = 0;
> +
> +		while ((fe = ata_force_get_fe_for_dev(dev, &idx))) {
> +			if ((fe->param.quirk_on & ATA_QUIRK_MAX_SEC) &&
> +			    fe->param.value)
> +				val = fe->param.value;

We could break out of the loop here. If there are other force max_sectors for
the same device, that a bad use of the kernel parameter and we can ignore the
other values.

The above suggestion keeps the first value specified, while your code keeps the
last value. So yes, this is really splitting hair :)

> +		}
> +	}
>  #endif
>  	if (val)
>  		goto out;


-- 
Damien Le Moal
Western Digital Research
