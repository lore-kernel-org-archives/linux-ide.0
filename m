Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307344;
	b=u2ulnD49MF5/svzb8pnKjfFjXsGNg5cvFQpHMHUlp/CWhI1mThgFM0gIHN++kGzMTx8Y
	 0mRblSL/TRFsbxGNMkSucbnY5I2OEYiOhy7rJnQjVsOHIOvvqkBCB0Y+NsFt3d0oAwjC6
	 YQXvIaHs+4l47xI1lkbPmPiQWlS2+1TRanJVwYa1rQ5zLfcFCnDaTFTsaT8YEEapXR5su
	 h4IOfXfRvZ92QXtZT9fT7tCaMRY9fyTHU37XbwoT7QA5vPjkSGVaVkQFFJm7HAlkkDwSD
	 SUEsS3Ic/SSCR5zYplEEeCmJ/KU574zN9X1mnFBAHn00tStrj90+NYUQu4P5UAKzUFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307344;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UFc7fzde+kZACins5qSyhdVmmFxbZBHOmWeEKcnQxuE=;
	b=amnmuAqaQ/5CrctZd7ZJWIW760I7OGTuidvcEB1zbrLQfdyA/8DAldNjAQI8QSEVtprV
	 0JyYpmcj+EUMXv0cX2PQCg6C+aR68MZa0vqhfMETvVv+bNlsf5mP/26BRBSU82ZjQFVPK
	 NKLoLfB/IgUQ/kX8p2J2mPdn5EZy42a7Leb8DgYXoYvbjbUfzCl1qL24vXTwsX1sQqtqv
	 AoJ+trwVaWB1/WGx/AarC0DEmv9gqYGNyG3KR4oVmVDFCSSC38K7J6GIHCXcaofsil1FB
	 Qg6OowI3EYzgDCdu8hsIZM62+whxYYBNvRMRlijdm4+yQe7LOFr6Ax2PYDkSE7bEuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IeICfbz9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED298606A322
	for <linux-ide@vger.kernel.org>; Thu,  3 Dec 2026 14:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IeICfbz9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31501F00893;
	Thu,  3 Dec 2026 14:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307343;
	bh=UFc7fzde+kZACins5qSyhdVmmFxbZBHOmWeEKcnQxuE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IeICfbz90uhKY7GT1RSstNQkuNFwo8Bs67wS98taMdm/bDh9wXgmMu06TR4GQhw5c
	 eQbvFrlpGvru92fhyT8M4f+xpM32URqQVvZolivBvl53NtxfySh04uWdQzxDdV4T6i
	 xn4se6qosCyYJU4My9NgbSiDfJbnOMpuEzSbunBVlRZHKGGjZYCh9Tn+xWfI+xTRly
	 DDCXKg7cJqaNr/XbnQDS+8gsk1NOfbZx397ALaVDZKgLG1TfDfmrKSrPIgAqAVfGIw
	 W66AycrYRVNlVx8mu+RayIQkcJ2E6wIPu9lDokUEgVS39o0/Xq+9a8uEbRsDvYai72
	 Bqy3K+yrEYe6A==
Date: Thu, 3 Dec 2026 15:15:40 +0100
From: Niklas Cassel <cassel@kernel.org>
To: keyborad hero <xiaoshifeng521@gmail.com>
Cc: linux-ide@vger.kernel.org, 1120831@bugs.debian.org
Subject: Re: ata: SSDSC2KB480G8 (XCV10120) also hits the 4 MiB timeout
Message-ID: <axF5jKBClWniF7dB@ryzen>
References: <CA+Yw5V+C-Ok0OHWV-9AfbSf+EejH54Z=0aSQgmmcGKjie5KM6w@mail.gmail.com>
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
In-Reply-To: <CA+Yw5V+C-Ok0OHWV-9AfbSf+EejH54Z=0aSQgmmcGKjie5KM6w@mail.gmail.com>

Hello XZY,

On Thu, Dec 03, 2026 at 07:02:19PM +0800, keyborad hero wrote:
> (Replying outside the thread; original patch:
>  https://lore.kernel.org/all/a293512b-dac6-46d8-b9fc-6dd6433816a2@kernel.org/)
> 
> Hi Niklas,
> 
> The -KG/XCV10120 max_sectors quirk looks incomplete: the 2.5" part with the
> same firmware fails identically.
> 
>   model      INTEL SSDSC2KB480G8   (2.5" SATA, not the M.2 -KG SKU)
>   firmware   XCV10120
>   host       Intel 9 Series PCH AHCI (Z97), 6.17.13, iommu=pt
>   link       6.0 Gbps, SError clean, CRC_Error_Count stable at 4
> 
> Symptom, right after the 1280 -> 4096 KiB default bump:
> 
>   ata1.00: exception Emask 0x0 SAct 0x7fdcf806 SErr 0x0 action 0x6 frozen
>   ata1.00: failed command: READ FPDMA QUEUED
>   ata1.00: cmd 60/00:08:00:70:5c/20:00:01:00:00/40 tag 1 ncq dma 4194304 in
>                     res ... Emask 0x4 (timeout)
>   ata1: hard resetting link
> 
> Four resets per boot, ~2 min of unresponsive userspace (udev settle blocks
> ifupdown2-pre, box comes up without a bridge).
> 
> Drive error log is empty and CRC does not move, so the command is accepted
> and then never completes in firmware -- not a transport problem.
> 
> Deterministic repro, read-only against the root disk, 16x
> `dd bs=4M iflag=direct`, 32 iterations each:
> 
>   max_sectors_kb=4096  -> 127 s, 75 timeout events
>   max_sectors_kb=2047  -> 4.5 s, 0 events
>   sequential throughput 383 vs 388 MB/s, i.e. the cap is free
> 
> Consistent with the same 8191-sector boundary; 8192 sectors is enough to
> wedge it. 2047 KiB has been clean in production since.
> 
> If you agree, the table entry would be:
> 
>   { "INTEL SSDSC2KB480G8", "XCV10120", 8191 },
>   ATA_QUIRK_MAX_SEC
> 
> A udev rule pinning queue/max_sectors_kb=2047 is the current stopgap.
> 
> Thanks,
> XZY

Please test:
https://lore.kernel.org/linux-ide/20261203141140.1480089-2-cassel@kernel.org/

And reply with your Tested-by: tag if it solves your problem.


Kind regards,
Niklas
