Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.195.37.255
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104764;
	b=OtvaxWl9sHoH8jImVLUEIKatAW+jrihcE/A/6W6CWClSV1u5ObEQQ9/B15FrU9Mo77GH
	 NMrXY6QHeoGS408HqKJUJT6GcLCpVT3SIFIkxuhdit1/WyDbduymBR93urgHaOwQiPUH9
	 A25yPwoHxrjSnslGHs2WPkIdvO16PYOvE1Z4DHrcMSQelXqhgr7u1cdicJq7ewxtyO97/
	 LzMTX7CJJ+qYErFLVFe8YzWN9IjTflnIbpwLuJTpbhlXNmu2ZpPnfPyZfV5h4up4zkQoB
	 BDkjbXQ0zo7GHU/kSNTeFbGGIrDFZJKFCPMJf1U60FRaLOSLJ6LaDDo6WboZhebXOyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104764;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qOo0/Oi+tHRhVcXfOrEIkVzkhPhgs2tU8Ef/zchu3ck=;
	b=cexKkAbNqnDtzIL7+opeLpj7P4j7YwcutfVyTRJ/b15uuUYl8y9PvyhEMSEE/Obox0VA
	 q4CeUX7CW6ClUS9MLu/u11oyJPtjIzsiNYkh+Ry4NW1resHfxamad8LY7HVs6PwQqhDL6
	 dyv4+ODNHHX1YdNsbfk971GkmFRPWTepemCNSt1sNvEE/r9ygEzaBlGHfwQYNvXAmTNYZ
	 DbVfxS67mSZLO00ZBf7AA7pPwYjmfAynWCRJ0AwYl9AeyS7up+p9aJAA/o9vaX1tRwKne
	 6H06YVLLMEQRH7Unz23/0G3s7UWba59XBTOAN40q4xdQgMOxqsDDUEsdnCpcqwSipdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dreschner.net;
	spf=pass smtp.mailfrom=dreschner.net;
	dkim=pass header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=MZfMvCwj;
	arc=none smtp.remote-ip=159.195.37.255
Received: from server-g12.dreschner.net (server-g12.dreschner.net [159.195.37.255])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357AA606A31A
	for <linux-ide@vger.kernel.org>; Thu, 24 Dec 2026 09:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dreschner.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dreschner.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=MZfMvCwj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dreschner.net;
	s=202602; t=1798104755;
	bh=dRh+UrbzxD+o0cXzBcai4mdhj7hJjb066ipWbyO/r8Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=MZfMvCwj9JfDwOZyzBhd+A+PMAEsVi+rgfznq65ll+xCSRiR2pcXt+tKn+t9R97mK
	 dp1/Vd2Vr4IgjzCjv6JEWgwt+7QTA4O3Ko3mWrT/nFK+ulZeUKVo1qDXjhzjXOIk/1
	 t97zoILChfT3NEzgIQ2WnqG6pyoLNWrzlsJQcf2Wp1rRigRzxRK8687EREIj9C1zQs
	 W/6TTpu41kzVtRMrE1fE8Ui9MTntSld+1uCBybcF0OVlZ05OOHBgTBgbfsGsORKn5Z
	 zvxlfChDiHEidU9Fh1Bwtcc1Dnjp4hynec+YDp6AgaDEO+xDySnaSL0uD+IjAWN3z5
	 flrMMvxJC4+HZ4f/BMceWh5t5zCOT3L5/IMQt9ao3E493GUr1l+49J9SBjcDfrIsgO
	 8vQ0iuDF56tikGtVhho5aSqQzzk5TF3GpGuy+o+S5xfYPR+NBLIbKxPJEtq0zPhPC6
	 xjg+1bZboUbzG0nE0qH2nefLMAS4vJua22FkY9wCkhePgDkwY0Yuys7Ih5uOwgozkq
	 H0ZK41oFp293wq6xG6Vpl9sGkbnrhYbf1fiFjaz7mAQbxDTsjT5gG/uKxNJ+JFl8sz
	 MOLDcy732mrF0U0PRryM2t2pxdp7rE0gA225rBx8uAbfPs0zbDiid5JCttfHqzCiLT
	 T4TgRrM+8X4tsA8x9R8/o6Ro=
Received: from [192.168.100.143] (p5dc2d0f4.dip0.t-ipconnect.de [93.194.208.244])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by server-g12.dreschner.net (Postfix) with ESMTPSA id 5C37B5F7F2;
	Thu, 24 Dec 2026 10:32:35 +0100 (CET)
Message-ID: <0e2be5c0-9ae0-45ae-9be8-7c841b9b7c3f@dreschner.net>
Date: Thu, 24 Dec 2026 10:32:34 +0100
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
To: Damien Le Moal <dlemoal@kernel.org>,
 David Dreschner <kernel-2026@dreschner.net>, sashiko-reviews@lists.linux.dev
Cc: linux-ide@vger.kernel.org, cassel@kernel.org
References: <20261220124831.736359-1-kernel-2026@dreschner.net>
 <sashiko-outbox-280362@kernel.org>
 <ce0eb0ef-4c80-4f91-9228-93b90a1483d4@dreschner.net>
 <4b78591b-4e3f-4333-945c-3d6d8846ec46@kernel.org>
 <206703ca-ee81-46ac-af2a-dc835a6803ae@dreschner.net>
 <883df9e0-6418-46da-a6db-d6369c71b338@kernel.org>
Content-Language: de-DE, en-US
From: David Dreschner <kernel-2026@dreschner.net>
In-Reply-To: <883df9e0-6418-46da-a6db-d6369c71b338@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Sorry, that was unclear. When libata refuses a device, it reserves the
port for it (ap->excl_link). If the other device sends a command after
the port became idle, but before the starved list is run, libata refuses
it as well and host_blocked gets set again. scsi_starved_list_run() then
does nothing, even with (1) fixed, and the port stays idle until the
blk-mq retry.

The original patch avoids this, so I will send a v2 of it with your
suggestions:

  - A small new function in scsi_lib.c runs the queue.
    scsi_run_queue_async() does not always do that here, because a
    command refused in ->queuecommand() does not set sdev->restarts.
  - ata_for_each_link() replaces the manual loop.
  - The new function holds a q_usage_counter reference, so
    blk_mq_destroy_queue() waits for it.

I also found a bug in blk-mq that can stall such ports for 6 s or
longer, even without my patch. I will send a fix to linux-block first.

Claude Code (claude-opus-5-6) did the analysis and drafted this mail.

Merry Christmas and happy holidays!

David

On 12/23/26 12:09, Damien Le Moal wrote:
> On 12/23/26 11:30, David Dreschner wrote:
>> There are two reasons:
>>
>> 1. If ->queuecommand() returns SCSI_MLQUEUE_HOST_BUSY, scsi_queue_rq()
>>      does not add the device to the starved list. So it has to wait for
>>      the blk-mq retry.
>>
>> 2. If I add it there, host_blocked stops scsi_starved_list_run(). It is
>>      set again when the port is idle, but reserved for the waiting device
>>      (ap->excl_link), and the other device sends a command.
>>
>> With both fixed, the starved list does its job. For 2, I let
>> scsi_starved_list_run() ignore host_blocked if no command is active.
> 
> You completely lost me here. I understand (1), but nothing about (2). "If I add
> it there" -> Where is "there"? "It is set again when the port is idle" -> What
> is set again?
> 
>> 4 KiB random reads per second on my two SSDs together, and the longest
>> read at QD8:
>>
>>                  original    only 1     1 + 2     my v2
>>      QD1            14482     14763     14835     14823
>>      QD8            18537      1182     32752     41798
>>      QD32           20414      2599     38329     42043
>>      longest      40.2 ms   32.1 ms    1.9 ms   16.2 ms
>>
>> v2 is faster because it switches between the SSDs less often. The
>> drawback from my last mail is the same with v2 and 1 + 2.
>>
>> I would prefer 1 + 2: it is slower than v2, but still much faster than
>> the original at QD8 and QD32, and its longest read is the shortest.
>> Should I send it as an RFC to linux-scsi? It affects all drivers that
>> refuse commands in ->queuecommand(), and I can only test libata.
> 
> Not sure what v2 patch is. I only see your original patch, which I think is not
> bad if we can cleanup the queue run to call a scsi function
> (scsi_run_queue_async() ?) and use a proper ata_for_each_link() loop instead of
> the manual for loop. ANd this all needs to be safe against concurrent devie removal.
> 

