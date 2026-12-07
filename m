Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646565;
	b=2OEjmr4x8bOLmWSz0q8WUXJO9E1VUqqtPDBlVuVdND8sHnXIxtPKFfUMOC4pV+H8pF7X
	 RtENLNbKiyFWHREP5sA8pxxK+P7YtDhA2jU4TQDfBxSKq4BDcLO3cJcJa6FaLQ/zHI8en
	 h5yPsLx4I1SVUMhKqUpRL+ks+SF2su8vL3i34m5UABEeTNgOZIV4H/1tXb3+5lEOqq0bU
	 65Gps9HgjpizdhsMpmmmE03XQKRdjAQP6oTtQz+XQFsg1jL7cY7ervk8ajpmyQUa/gKsH
	 ZSecN+doEalged9RQ5ZAMPkk2BoyJyMnBxzizUAfCC+ADPy4J07olEhKwAWSgql5BQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646565;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=5CMYBR4CeMmw3dgvzBvtQkJ5aBP7bgOjAYGtUbHDNA4=;
	b=2ScwKBpEM4IKqpE4qLPKB0K08WB3m1jIdRcC0+LK5jZNl3yWgapUCvYdbhtnRv4gOCDD
	 HLHwobFoBaCk7ECXYbEjyQULJXwvFQPG0IHvCd8L8peZW6RVIu+XKrBL6yef15DIkNpCY
	 eZu99nvU5S+ronV9cnl17CicQ+QC5DUq15OnVilcSUYYBUGd9Peo+6YXEYuC1HwCLJMHP
	 MmgP6q7YNssAedkM4bWHeSt7QHL7314sYmukT4r8BYRQN64ePjq9OxERsTrQFqE5lYEJ3
	 QrXpEPpFm93XP1FiwNMVzoORxX32sZh3WzkYbqiEnrVJ6//BM8Xq4jDLP2zMI0OyNrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZx44SZG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFA4606A31F;
	Mon,  7 Dec 2026 12:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZx44SZG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CCA81F00936;
	Mon,  7 Dec 2026 12:29:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646565;
	bh=5CMYBR4CeMmw3dgvzBvtQkJ5aBP7bgOjAYGtUbHDNA4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=HZx44SZGeSDkjZZjFuZRI3sNWdZBHJvoygF9MNmRojNdAGZhTYvC44/9SWeVinU87
	 hkH5SPMQGFb1kz0CN0hwKEdBo6G/q447ZBKeEdZ9pl7qFpsiEx/CPUmJfkwWRrpWFY
	 dPsb7rqhILA9HVyZYhu8JTmZEQwlFEbbUqoxw6fGind2WZVH9p2+ulb5WwhDzOwgkP
	 THpNu8Og4u4c7Wl/kvjFOKUdRzaK/k7rEBYAVqHeIaFPljEo7DdnV8L6g/qVUzXPxg
	 ra0cF/Ug09W5Iy2ZYeSA36gKlwNyIVx0Pl64BHUhmY08WF+PexRVF2d47UaNxnWXRV
	 7s7En++Ts8prw==
From: Niklas Cassel <cassel@kernel.org>
To: Damien Le Moal <dlemoal@kernel.org>, John Garry <john.garry@linux.dev>, 
 Johannes Thumshirn <johannes.thumshirn@wdc.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@suse.de>, 
 Niklas Cassel <cassel@kernel.org>
Cc: keyborad hero <xiaoshifeng521@gmail.com>, stable@vger.kernel.org, 
 Jens Axboe <axboe@kernel.dk>, linux-ide@vger.kernel.org
In-Reply-To: <20261203141140.1480089-2-cassel@kernel.org>
References: <20261203141140.1480089-2-cassel@kernel.org>
Subject: Re: [PATCH] ata: libata-core: Quirk INTEL SSDSC2KB480G8
 max_sectors
Message-Id: <179664656324.3040185.10688994935589758381.b4-ty@kernel.org>
Date: Mon, 07 Dec 2026 13:29:23 +0100
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3

On Thu, 03 Dec 2026 15:11:41 +0100, Niklas Cassel wrote:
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
> [...]

Applied to libata/linux.git (for-7.4-fixes), thanks!

[1/1] ata: libata-core: Quirk INTEL SSDSC2KB480G8 max_sectors
      https://git.kernel.org/libata/linux/c/948b5510

Kind regards,
Niklas

