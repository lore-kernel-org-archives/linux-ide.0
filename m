Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983346;
	b=H0b/AESQzITxVmcMEj79sEqmUHo71WjGTGYESPj0tDo2Z3dp3q/LI73X19UqQDYow09t
	 6k06rikhiV/lq/HRO2OIRgwebydIUJNZbrT5hDHr166QC18Af18m3YKi7Fz9iC+KP2JDG
	 ymOgwSpDFL7liwOuE/O6Ek+2RmqmZlgCn0au2Kdv+V93QMZbWMhvoC0b2ArueiGCA9i+q
	 CVnSAv2cI7GPw7wbJqja1YgJHJWpaZv73++BCiLhsjBJb+iBILJNCyNJ2va91zSJ4uCuN
	 pSgX3h6zgEgVoWhErmdyO2701vV9iYwbPlbRuVLWYilbfQmlz8wj+Z2ljO3Nz0FO02Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983346;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wZIOCFiTbQbGoJtuuOaQw4ldZpxo6J5UR7WCQrdG9jI=;
	b=RJIAPrPlUkNwzumaitRfEuresGzQxXxBeV1A1ma4fPXrt/YEJx2fACKgmLckLsJxS72H
	 bO+Z5tTx2hYdTLlmwwLfErBkC8A8H7i0SHV63qMsfOZYN+GtfayCzqKAwXg5oYBGnoSNO
	 uV7dF2swSohs+5qW9fHG5SUiy+ZxWppreWtE8muitl4X3hCkt3DKZRy66A4nFzKoJzN7U
	 LNSsm7iIMG4lyIkCEDpu5FieRt7AeOhqpeceeg8FCeDazG1CDCpkz1uwLhK9mQvM23t5g
	 KBRjoXv9VI+DJTQ9nZYve/D96ijQxt4r3Yikp9ubD7QUKgL0lnjv+ngnKf9u+jrzxfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H2yLgmX/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5B2606A31A;
	Tue, 22 Dec 2026 23:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2yLgmX/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 364A21F000DA;
	Tue, 22 Dec 2026 23:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983345;
	bh=wZIOCFiTbQbGoJtuuOaQw4ldZpxo6J5UR7WCQrdG9jI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=H2yLgmX/P3uZqN77UUhh94fjkKk2zEjZz/518WK7eZDs0SZiMWormSNE7VI71fV4r
	 ObIJE6Z80+CQ3pHVMBpv3pvWny7XA1Wxj7QQMcRMw6+JIWLbnpp/FdiW20qxrf6AGZ
	 dD0fbpAj0x2qmaxYdBz9mQJgIvnXi3akse4/MmGc5gnorTk7z78LyVlp2X11q38Lvb
	 DNHEMStUjAWPiqyFomVXzcko2vr1R/FoKEo8n7GPDsET/rxp6/I7G4BtdmvDW9TwD4
	 JdxdRxRIBCUYOI7cv8oJQAJxWoUnAQm70A2VFtLJM3X/QDyeXCaZ+3TBrco9dx6cl9
	 I/KddHt2UhWmw==
Message-ID: <4b78591b-4e3f-4333-945c-3d6d8846ec46@kernel.org>
Date: Wed, 23 Dec 2026 08:49:03 +0900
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
Subject: Re: [RFC PATCH] ata: libata-scsi: avoid stalls when switching between
 PMP links
To: David Dreschner <kernel-2026@dreschner.net>,
 sashiko-reviews@lists.linux.dev
Cc: linux-ide@vger.kernel.org, cassel@kernel.org
References: <20261220124831.736359-1-kernel-2026@dreschner.net>
 <sashiko-outbox-280362@kernel.org>
 <ce0eb0ef-4c80-4f91-9228-93b90a1483d4@dreschner.net>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <ce0eb0ef-4c80-4f91-9228-93b90a1483d4@dreschner.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 02:25, David Dreschner wrote:
> Thanks. I have a v2 for these points and will send it once I know
> whether the approach is OK.
> 
> 1. Race with the removal of a device: right. It takes a removal through
>     the SCSI layer (echo 1 > /sys/block/sdX/device/delete), because on
>     hot unplug libata clears dev->sdev first. v2 holds a q_usage_counter
>     reference while it runs the queue. With an artificially widened race
>     window, KASAN reported a use-after-free with v1 and nothing with v2.
> 
> 2. Wake-ups during EH: useless, but harmless, because
>     scsi_restart_operations() runs all queues afterwards. v2 skips them.
> 
> 3. Too many wake-ups: if a link has reserved the port (ap->excl_link),
>     v2 wakes only that link. In a VM, v1 and v2 are equally fast with two
>     and three devices.
> 
> While testing v2, I found a drawback of both versions that I had not
> mentioned. A device with one small command at a time now gets one turn
> per batch of the other device. Before, it could send many commands while
> the other device waited for its retry. In a VM with a simulated port
> multiplier, with 4 KiB reads (QD1) on one device and 256 KiB writes
> (QD16) on the other:
> 
>                          before       v2
>    reads per second        1889       83
>    longest read           52 ms    21 ms
>    writes              142 MB/s 294 MB/s
> 
> On my SSDs, with big reads on the other device, the small reads are then
> about as slow as if both went to the same SSD: medians of 72 and 66 per
> second on two SSDs, 67 and 64 on one (1 MiB reads, QD4).
> 
> Damien, Niklas: is that acceptable? And is it OK to run the queues from
> libata, or would you prefer a helper in the SCSI layer?

Calling the block layer directly from libata is not great, to say the least.
Given that the scsi layer tightly manages the queue reruns, that could also
cause troubles. So I am not too warm to this.

But more importantly, something is off here: scsi_end_request() calls
scsi_run_queue_async() which calls either the requeue work if the host
starved_list is not empty or blk_mq_run_hw_queues() otherwise.

So if the host starved list is not empty, the queues for all devices with
deferred commands should be restarted when a command complete on one of the
devices. That is: scsi_requeue_run_queue() -> scsi_run_queue() ->
scsi_starved_list_run() should run the queues for all devices that had starved
commands on the starved list.

That is clearly not happening, or happening too slowly? I think we need to dig
into this as that should be the appropriate way to do what your patch is
attempting. Since you have a working setup, could you try to figure out why the
starved list is not doing its job?

-- 
Damien Le Moal
Western Digital Research
