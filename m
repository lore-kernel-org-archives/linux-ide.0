Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370267;
	b=mHlhvqDQcPpJGiUEnsa69B/RVNbY1Ife7l8InL2I0IGUjTippwd+TDjDs5hmTSvn3lW4
	 NUxfrcgdJVT+PMdcROVWSEcazrN5f/8HFGJPV9VsDn+rtLQUwlSxZA5fegDp4XxUSf1GV
	 8inHtuSrMHqIFwYyoBHuvbR00fdAoskY03IM+jT4p+Q/VLlxMj7Ti5PVV3/ndlrO43Ok9
	 8WCjw3JJdK6mM1HJfpUzOZep6OB942fbPRBgmWw0jGHnE4gHDtBBmbGEQBvAxXiuzYiyX
	 FLxO/UAhXERJLZFPZY/Ecz9/pCzazyn2xeZVn4B5RSK5WiO8+ZIMQdQhR+0QcEhVopw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370267;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Jr1JL05jHg7vAz2Hcd2iosF3eK8No8nORu6uoRzjm1I=;
	b=qW4AGDmnwK49LWKr1cIiG45xh3bOa75+dVWkmP6fNA2Io23jpp6H4e33SksPtYV4RvqH
	 z9WwhAg1v/fIcBvlzGH69lg+V/9UNFJAVjRYke27Aqe1xT5qUHR9e6FeL7luaPWBrAAwg
	 KUsZ6GAfiF3NtlIUlZ1ZOJJi2iwRrpsMLXuBCxeP/ZSrOQ7h+sdHhgPDDDFMxzOqD0gy5
	 PEdga3kIWuRmUgQLNmaoEy3KorXZgTIOw8n0KN+sp/TDHG4lfqemSpWJgVkn2VYu8yQC5
	 vCRGmKK5S5Cp8rebt32K0XhCt+HEAcG2KZgOvF9rr4Gfpu6Kr5hpH4i5uqoSVL3JJaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C70/ReZw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2DA606A322;
	Fri,  4 Dec 2026 07:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C70/ReZw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64851F000CE;
	Fri,  4 Dec 2026 07:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796370267;
	bh=Jr1JL05jHg7vAz2Hcd2iosF3eK8No8nORu6uoRzjm1I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=C70/ReZwKZct8FCMNu1X7a/yYaWTEtBa9f9feLa5jKgHBwGuJ1Qjz0wHMM1nCT5KJ
	 TU4yc/AZBGvEXA47BC2S88j0YEMm5jMT5J1s1NxCYZmo3xob7yUu8mWQoytL3i0hMW
	 CVkAoTP19D7aA6T5ip6LfPCS6T8tDrnhVCRvUFmFuxaKvmA1G1BLBm5/gCgPOO6Yrx
	 J7OqvOfnIBX/joBpRNhH9Ihj5OM0lwA3KIvnYyo6HHDM34tYmdau87vnAwOuCxa8mB
	 4J4VqLWI+McSamxgYr6SCk1oVk9qbf24TlpaGup/UaOXoJuL2sc6BIF3ETFR9PSWot
	 mIHjeLcRFAyIw==
Message-ID: <b1a52a13-02d0-415f-9964-63445431f896@kernel.org>
Date: Fri, 4 Dec 2026 16:44:24 +0900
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
Subject: Re: [PATCH] ata: libata-core: Quirk INTEL SSDSC2KB480G8 max_sectors
To: Niklas Cassel <cassel@kernel.org>, John Garry <john.garry@linux.dev>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@suse.de>
Cc: keyborad hero <xiaoshifeng521@gmail.com>, stable@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>, linux-ide@vger.kernel.org
References: <20261203141140.1480089-2-cassel@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261203141140.1480089-2-cassel@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 23:11, Niklas Cassel wrote:
> Commit 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP") increased
> the default max_sectors_kb from 1280 KiB to 4096 KiB.
> 
> INTEL SSDSC2KB480G8 with FW rev XCV10120 times out when sending I/Os of
> size 4096 KiB:
> 
>   ata1.00: exception Emask 0x0 SAct 0x7fdcf806 SErr 0x0 action 0x6 frozen
>   ata1.00: failed command: READ FPDMA QUEUED
>   ata1.00: cmd 60/00:08:00:70:5c/20:00:01:00:00/40 tag 1 ncq dma 4194304 in
>            res ... Emask 0x4 (timeout)
>   ata1: hard resetting link
> 
> INTEL SSDSC2KG480G8 with the same FW rev has the same problem, and is
> already quirked with ATA_QUIRK_MAX_SEC, with value 8191 (sectors).
> 
> Instead of adding new entries, extend the existing SSDSC2KG480G8 entries
> to also match the SSDSC2KB480G8. The SSDSC2KB480G8 keeps
> ATA_QUIRK_ZERO_AFTER_TRIM, which it previously got from the "INTEL*SSD*"
> entry.
> 
> Reported-by: keyborad hero <xiaoshifeng521@gmail.com>
> Closes: https://lore.kernel.org/linux-ide/CA+Yw5V+C-Ok0OHWV-9AfbSf+EejH54Z=0aSQgmmcGKjie5KM6w@mail.gmail.com/
> Fixes: 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP")
> Cc: stable@vger.kernel.org
> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Looks OK to me.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
