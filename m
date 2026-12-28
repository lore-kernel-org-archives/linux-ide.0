Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439797;
	b=ytQOFvBw4WQBSmQQfJUh/UYyRJwD+lg8gaPFDQeYzV2dKx1JW4+3UHpv8ImFmwar0ssT
	 nA2+Ug/3DDyp3fhksuR2D0NQaV1/N4Oq/eLBb2aks5HYgN+l+xWq8B2fXhKk5UKbi48Ma
	 CCHoSp8OWsiewiGBSCTupYhiVEy9kcJi6cBXSdWszDf7rgyCLoD/Z1mTsV8GlrNwnvlc6
	 ipK4iXB/C8PwTK5DPV5INBjwSOlgaxX80BpsX+Cxj0g9vymp5ftm9bfV0FItRYOGNZdID
	 wGpxML9ZJp4a8JWYN6YHGVpFIowmh/OtbLmpTx4C5MijuGrgx/Q/rknIdq3S1ROx4RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439797;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PsOXn1+zfTeQ/tfgZ35Dxxx3VugVvBd+XbkXorEkE/k=;
	b=KQKif+s0GV9KdYwXG09Gmd+rbkx0TFoWdiyAMlWhM6QTOlJPjlegXYQ2HoW4F7GqfVVv
	 gXrEMF4215LceFh7KLxlHijMUhuG38goMuR1yz6NuF8mhFesG1J80TmuWs7+wv+WLSvkC
	 ubV/X7fHEFUc/+WDb7WKu5ngYKdnb+L55hvXeSI3G7zae3l54IkPGxRHK/vQqtm7mJwkD
	 SkgbySi2XTis2tSYOn+kdrEmj+GItZN6AcBnDLDpYbhbHK6TQKF/mwMOkJooO02Qg4ytL
	 1+vqlsUJuVf+o1OZ98i3UdFI1njI9viY4iQLyTUpma9bNx6CGTJBCM7d7durwpNfJ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXYmtkBO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B47C606A31F;
	Mon, 28 Dec 2026 06:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXYmtkBO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8161F000D9;
	Mon, 28 Dec 2026 06:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798439796;
	bh=PsOXn1+zfTeQ/tfgZ35Dxxx3VugVvBd+XbkXorEkE/k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XXYmtkBOiBYoYPU4TFbi0EOPr4aSOHUz14SQOPqI6dv8+s9P2NHtrkYl0Fp3PKzjl
	 18DmHgrpRJSae60hpWuJqDuLQMIAnwKz8GNzN0P5cI34Pt3DhuKhiULNXIH+X526ji
	 T0RK3AWb3l9lDb4ndCDFXY2y4fQP+HQb3BGKUk8D2UdQx8yETeTDcX7hlUWMq4YbeM
	 F2cH3MNji1j9Gjfek77dWyRSuV67aFiaiSg8EoJ+tUAo6YYk6pMnaxW/wptHTl0KOp
	 TXB7yEZIP3k09dqInGBJvfoVnPA1nXkguXkD9iMR6cpIqmNcp0xIUjNtO2MFAHwqYt
	 OuzBYXKmDRFfw==
Message-ID: <fd1115ff-e67d-431a-b82c-1940c7780c21@kernel.org>
Date: Mon, 28 Dec 2026 15:36:32 +0900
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
Subject: Re: [PATCH] ata: libata-core: Quirk INTEL SSDSC2KB240G8 max_sectors
To: Jack Sweeney <jackhsweeney1@gmail.com>, cassel@kernel.org
Cc: linux-ide@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261228052944.72682-1-JackHSweeney1@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261228052944.72682-1-JackHSweeney1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/28/26 14:29, Jack Sweeney wrote:
> Commit 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP") increased
> the default max_sectors_kb from 1280 KiB to 4096 KiB.
> 
> INTEL SSDSC2KB240G8 with FW rev XCV10120 times out when sending I/Os of
> size 4096 KiB:
> 
>   ata1.00: exception Emask 0x0 SAct 0xffffffff SErr 0x0 action 0x6 frozen
>   ata1.00: failed command: READ FPDMA QUEUED
>   ata1.00: cmd 60/00:40:e2:bb:81/20:00:0d:00:00/40 tag 8 ncq dma 4194304 in
>   ata1.00: status: { DRDY }
>   ata1: hard resetting link
> 
> This reproduces on demand with parallel 4 MiB O_DIRECT reads: with
> max_sectors_kb set to 4096, commands start timing out immediately, while
> the same workload with max_sectors_kb set to 4095 completes without
> errors.
> 
> INTEL SSDSC2KG480G8 and SSDSC2KB480G8 with the same FW rev have the same
> problem, and are already quirked with ATA_QUIRK_MAX_SEC, with value 8191
> (sectors). Do the same for the SSDSC2KB240G8. The SSDSC2KB240G8 keeps
> ATA_QUIRK_ZERO_AFTER_TRIM, which it previously got from the "INTEL*SSD*"
> entry.
> 
> The timeouts were diagnosed, and this patch written and tested, with the
> help of Claude Code.
> 
> Fixes: 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Jack Sweeney <JackHSweeney1@gmail.com>
> ---
> 
> Seen on a Supermicro SYS-5018D-FN8T (Intel 8086:8c02 AHCI) running the
> Proxmox VE kernel 7.0.14-36-pve.
> 
> Tested on the unpatched kernel by changing queue/max_sectors_kb, using 24
> threads doing random 4 MiB O_DIRECT reads from hugepage backed buffers:
> 
>   max_sectors_kb  duration  data read  avg request  timeouts
>   1280            19 s       9446 MiB  1021 KiB     none
>   4095            31 s      15835 MiB  2041 KiB     none
>   4096            142 s        96 MiB  3937 KiB     yes, 128 failed commands
> 
> At 4095 each 4 MiB read is split in two, hence the lower average. All 10
> timeouts logged during the five days before the test also had a 4096 KiB
> command outstanding.
> 
> Also tested with this patch applied to the Proxmox VE 7.0.14-36 kernel
> source (reduced driver config, started with kexec), with nothing else
> limiting max_sectors_kb:
> 
>   ata1.00: Model 'INTEL SSDSC2KB240G8', rev 'XCV10120', applying quirks: zeroaftertrim maxsec
>   ata1.00: maxsec quirk is using value: 8191
> 
>   max_hw_sectors_kb and max_sectors_kb both came up as 4095. The same
>   workload ran for 61 s and read 31567 MiB, with no timeouts and no
>   failed commands.
> 
> Build-tested on mainline at a79543c10b20 (x86_64, drivers/ata only, W=1,
> no warnings). Not booted on mainline.
> 
> Same problem as the recent SSDSC2KB480G8 fix:
> https://lore.kernel.org/linux-ide/20261203141140.1480089-2-cassel@kernel.org/
> I kept a separate entry instead of widening the 480G8 pattern, so that it
> does not match models I can't test.
> 
>  drivers/ata/libata-core.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
> index d4d6759..51ddd46 100644
> --- a/drivers/ata/libata-core.c
> +++ b/drivers/ata/libata-core.c
> @@ -4203,6 +4203,7 @@ static const struct ata_dev_quirk_value __ata_dev_max_sec_quirks[] = {
>  	{ "LITEON CX1-JB*-HP",		NULL,		1024 },
>  	{ "LITEON EP1-*",		NULL,		1024 },
>  	{ "DELLBOSS VD",		"MV.R00-0",	8191 },
> +	{ "INTEL SSDSC2KB240G8",	"XCV10120",	8191 },
>  	{ "INTEL SSDSC2K[BG]480G8",	"XCV10120",	8191 },
>  	{ "INTEL SSDSCKKB240G8",	"XC311102",	8191 },

Looks good, and the culprit here seems to be FW XCV10120...

Applied to for-7.5-fixes.

-- 
Damien Le Moal
Western Digital Research
