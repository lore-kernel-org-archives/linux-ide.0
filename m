Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024166;
	b=Kxp5mi5o0rIeMt4FYI/eyC3wWM8XRPCTFEJbXGXBN0ma4VJ1S2aTb/EG6/jW1hYn4F13
	 mhEOJOGiZA9xYDsdfI2fRr1De2v+wFxitlj403L3fNBNNOaC6yevT/++xBI/EGgmw7rHo
	 tHFyupOOttonY3H2Hx/7jvjhPGYM5mfdC7HTyL4kFSecPHZcQ7hkGnkdBJRvZQHs2sKAv
	 qYKAsTynxIQciyU4WB60OwBcyhlbXlCexY7zmxP7GoNi5IEVd+EjYoEkrULW8N2Eh9ruV
	 xEHnm7VFmLxKFaeGyh5jylUZHFqiMO7wWqjRD7fGLb5HZMOgRcmh9APqkZozpafzCkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024166;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JJwxP+WUMxEsaYaQjGmJr0aY1jI3SWZ8V9t3HSsfVDI=;
	b=Wg6Mfl0ItuzPtN7cWSUUzyMq7j+ep2+N3b+zqeao2lOs97fz432V87pmYrYAFMjHA/Fk
	 w0spilIjiuDTWxqQgK+nh0UEGEXUeSGiJsM2UHH7NaGZU8XSl5ulD7XHOa1N0oE2V7k6Y
	 2WSokrrbFksc/6MduflMRAy8ERsk5THl3JiUHS8DMMP3hsYiWIWkUzYrEEiQdaV9mOqxn
	 B7eeAxhZKxqKgyR9rW2mUeiYAc+GaJrqRwkUxCGQZJVI530Pg0BHNj5NPNKY/8LbEx7lv
	 BLZbGWFWFqLenxGM5N6nzkxUx8Iak6e7FQ62a5ugSQ/v0TwgWHzubuau9xMwTs2wnsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRknpiBM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A52606A31A;
	Wed, 23 Dec 2026 11:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRknpiBM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A58FB1F000D9;
	Wed, 23 Dec 2026 11:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024166;
	bh=JJwxP+WUMxEsaYaQjGmJr0aY1jI3SWZ8V9t3HSsfVDI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fRknpiBMadFxGCK4wqf5FjNSYrUKybyvtxljXPyelLH/FAbbbKuG0vVnk5C2DZ/BE
	 khnQQzVDABMueTCXI+wRBLIHZtjXPu+PzfdfWVR+piSs+HY1V5GN16QFMKjSrlyIbC
	 gZ9u2TCexr3tV6JEZtE3vZdW22EP3WXuh5lnHvC+N8Zpl+S8e98YFWWP+h+B0pbWxh
	 TwI2DyGJPIK2l8VfjadurKtBABIXu9va/GgLtLt2haiwpImylWHIfdFLeBziRGVvUK
	 IaTDvVDoRG76dSaeTkCZrtTm29CyrdW2LVdwyyI6cRb4L/+k3H0J26RqBs9wqTchsL
	 +sPJ+0Gc5/7wg==
Message-ID: <883df9e0-6418-46da-a6db-d6369c71b338@kernel.org>
Date: Wed, 23 Dec 2026 20:09:23 +0900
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
To: David Dreschner <david@dreschner.net>,
 David Dreschner <kernel-2026@dreschner.net>, sashiko-reviews@lists.linux.dev
Cc: linux-ide@vger.kernel.org, cassel@kernel.org
References: <20261220124831.736359-1-kernel-2026@dreschner.net>
 <sashiko-outbox-280362@kernel.org>
 <ce0eb0ef-4c80-4f91-9228-93b90a1483d4@dreschner.net>
 <4b78591b-4e3f-4333-945c-3d6d8846ec46@kernel.org>
 <206703ca-ee81-46ac-af2a-dc835a6803ae@dreschner.net>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <206703ca-ee81-46ac-af2a-dc835a6803ae@dreschner.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 11:30, David Dreschner wrote:
> There are two reasons:
> 
> 1. If ->queuecommand() returns SCSI_MLQUEUE_HOST_BUSY, scsi_queue_rq()
>     does not add the device to the starved list. So it has to wait for
>     the blk-mq retry.
> 
> 2. If I add it there, host_blocked stops scsi_starved_list_run(). It is
>     set again when the port is idle, but reserved for the waiting device
>     (ap->excl_link), and the other device sends a command.
> 
> With both fixed, the starved list does its job. For 2, I let
> scsi_starved_list_run() ignore host_blocked if no command is active.

You completely lost me here. I understand (1), but nothing about (2). "If I add
it there" -> Where is "there"? "It is set again when the port is idle" -> What
is set again?

> 4 KiB random reads per second on my two SSDs together, and the longest
> read at QD8:
> 
>                 original    only 1     1 + 2     my v2
>     QD1            14482     14763     14835     14823
>     QD8            18537      1182     32752     41798
>     QD32           20414      2599     38329     42043
>     longest      40.2 ms   32.1 ms    1.9 ms   16.2 ms
> 
> v2 is faster because it switches between the SSDs less often. The
> drawback from my last mail is the same with v2 and 1 + 2.
> 
> I would prefer 1 + 2: it is slower than v2, but still much faster than
> the original at QD8 and QD32, and its longest read is the shortest.
> Should I send it as an RFC to linux-scsi? It affects all drivers that
> refuse commands in ->queuecommand(), and I can only test libata.

Not sure what v2 patch is. I only see your original patch, which I think is not
bad if we can cleanup the queue run to call a scsi function
(scsi_run_queue_async() ?) and use a proper ata_for_each_link() loop instead of
the manual for loop. ANd this all needs to be safe against concurrent devie removal.

-- 
Damien Le Moal
Western Digital Research
