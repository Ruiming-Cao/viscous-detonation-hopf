import Round2uBatch2486Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2486G144 : Budget r2486Packed 2486 r2486Den 2304 16 1 := by decide +kernel
private theorem r2486G145 : Budget r2486Packed 2486 r2486Den 2320 16 1 := by decide +kernel
private theorem r2486G146 : Budget r2486Packed 2486 r2486Den 2336 16 1 := by decide +kernel
private theorem r2486G147 : Budget r2486Packed 2486 r2486Den 2352 16 1 := by decide +kernel
private theorem r2486G148 : Budget r2486Packed 2486 r2486Den 2368 16 4 := by decide +kernel
private theorem r2486G149 : Budget r2486Packed 2486 r2486Den 2384 16 251 := by decide +kernel
private theorem r2486G150 : Budget r2486Packed 2486 r2486Den 2400 16 125 := by decide +kernel
private theorem r2486G151 : Budget r2486Packed 2486 r2486Den 2416 16 233 := by decide +kernel
private theorem r2486G152 : Budget r2486Packed 2486 r2486Den 2432 16 111 := by decide +kernel
private theorem r2486G153 : Budget r2486Packed 2486 r2486Den 2448 16 82 := by decide +kernel
private theorem r2486G154 : Budget r2486Packed 2486 r2486Den 2464 16 91 := by decide +kernel
private theorem r2486G155 : Budget r2486Packed 2486 r2486Den 2480 16 108 := by decide +kernel
private theorem r2486G156 : Budget r2486Packed 2486 r2486Den 2496 16 117 := by decide +kernel
private theorem r2486G157 : Budget r2486Packed 2486 r2486Den 2512 16 142 := by decide +kernel
private theorem r2486G158 : Budget r2486Packed 2486 r2486Den 2528 16 77 := by decide +kernel
private theorem r2486G159 : Budget r2486Packed 2486 r2486Den 2544 16 253 := by decide +kernel
private theorem r2486G160 : Budget r2486Packed 2486 r2486Den 2560 16 273 := by decide +kernel
private theorem r2486G161 : Budget r2486Packed 2486 r2486Den 2576 16 296 := by decide +kernel
private theorem r2486G162 : Budget r2486Packed 2486 r2486Den 2592 16 364 := by decide +kernel
private theorem r2486G163 : Budget r2486Packed 2486 r2486Den 2608 16 396 := by decide +kernel
private theorem r2486G164 : Budget r2486Packed 2486 r2486Den 2624 16 421 := by decide +kernel
private theorem r2486G165 : Budget r2486Packed 2486 r2486Den 2640 16 775 := by decide +kernel
private theorem r2486G166 : Budget r2486Packed 2486 r2486Den 2656 16 755 := by decide +kernel
private theorem r2486G167 : Budget r2486Packed 2486 r2486Den 2672 16 654 := by decide +kernel
private theorem r2486G168 : Budget r2486Packed 2486 r2486Den 2688 16 24 := by decide +kernel
private theorem r2486G169 : Budget r2486Packed 2486 r2486Den 2704 4 0 := by decide +kernel
private theorem r2486S2304N32 : Budget r2486Packed 2486 r2486Den 2304 32 2 := @join r2486Packed 2486 r2486Den 2304 16 16 1 1 r2486G144 r2486G145
private theorem r2486S2336N32 : Budget r2486Packed 2486 r2486Den 2336 32 2 := @join r2486Packed 2486 r2486Den 2336 16 16 1 1 r2486G146 r2486G147
private theorem r2486S2368N32 : Budget r2486Packed 2486 r2486Den 2368 32 255 := @join r2486Packed 2486 r2486Den 2368 16 16 4 251 r2486G148 r2486G149
private theorem r2486S2400N32 : Budget r2486Packed 2486 r2486Den 2400 32 358 := @join r2486Packed 2486 r2486Den 2400 16 16 125 233 r2486G150 r2486G151
private theorem r2486S2432N32 : Budget r2486Packed 2486 r2486Den 2432 32 193 := @join r2486Packed 2486 r2486Den 2432 16 16 111 82 r2486G152 r2486G153
private theorem r2486S2464N32 : Budget r2486Packed 2486 r2486Den 2464 32 199 := @join r2486Packed 2486 r2486Den 2464 16 16 91 108 r2486G154 r2486G155
private theorem r2486S2496N32 : Budget r2486Packed 2486 r2486Den 2496 32 259 := @join r2486Packed 2486 r2486Den 2496 16 16 117 142 r2486G156 r2486G157
private theorem r2486S2528N32 : Budget r2486Packed 2486 r2486Den 2528 32 330 := @join r2486Packed 2486 r2486Den 2528 16 16 77 253 r2486G158 r2486G159
private theorem r2486S2560N32 : Budget r2486Packed 2486 r2486Den 2560 32 569 := @join r2486Packed 2486 r2486Den 2560 16 16 273 296 r2486G160 r2486G161
private theorem r2486S2592N32 : Budget r2486Packed 2486 r2486Den 2592 32 760 := @join r2486Packed 2486 r2486Den 2592 16 16 364 396 r2486G162 r2486G163
private theorem r2486S2624N32 : Budget r2486Packed 2486 r2486Den 2624 32 1196 := @join r2486Packed 2486 r2486Den 2624 16 16 421 775 r2486G164 r2486G165
private theorem r2486S2656N32 : Budget r2486Packed 2486 r2486Den 2656 32 1409 := @join r2486Packed 2486 r2486Den 2656 16 16 755 654 r2486G166 r2486G167
private theorem r2486S2688N20 : Budget r2486Packed 2486 r2486Den 2688 20 24 := @join r2486Packed 2486 r2486Den 2688 16 4 24 0 r2486G168 r2486G169
private theorem r2486S2304N64 : Budget r2486Packed 2486 r2486Den 2304 64 4 := @join r2486Packed 2486 r2486Den 2304 32 32 2 2 r2486S2304N32 r2486S2336N32
private theorem r2486S2368N64 : Budget r2486Packed 2486 r2486Den 2368 64 613 := @join r2486Packed 2486 r2486Den 2368 32 32 255 358 r2486S2368N32 r2486S2400N32
private theorem r2486S2432N64 : Budget r2486Packed 2486 r2486Den 2432 64 392 := @join r2486Packed 2486 r2486Den 2432 32 32 193 199 r2486S2432N32 r2486S2464N32
private theorem r2486S2496N64 : Budget r2486Packed 2486 r2486Den 2496 64 589 := @join r2486Packed 2486 r2486Den 2496 32 32 259 330 r2486S2496N32 r2486S2528N32
private theorem r2486S2560N64 : Budget r2486Packed 2486 r2486Den 2560 64 1329 := @join r2486Packed 2486 r2486Den 2560 32 32 569 760 r2486S2560N32 r2486S2592N32
private theorem r2486S2624N64 : Budget r2486Packed 2486 r2486Den 2624 64 2605 := @join r2486Packed 2486 r2486Den 2624 32 32 1196 1409 r2486S2624N32 r2486S2656N32
private theorem r2486S2304N128 : Budget r2486Packed 2486 r2486Den 2304 128 617 := @join r2486Packed 2486 r2486Den 2304 64 64 4 613 r2486S2304N64 r2486S2368N64
private theorem r2486S2432N128 : Budget r2486Packed 2486 r2486Den 2432 128 981 := @join r2486Packed 2486 r2486Den 2432 64 64 392 589 r2486S2432N64 r2486S2496N64
private theorem r2486S2560N128 : Budget r2486Packed 2486 r2486Den 2560 128 3934 := @join r2486Packed 2486 r2486Den 2560 64 64 1329 2605 r2486S2560N64 r2486S2624N64
private theorem r2486S2304N256 : Budget r2486Packed 2486 r2486Den 2304 256 1598 := @join r2486Packed 2486 r2486Den 2304 128 128 617 981 r2486S2304N128 r2486S2432N128
private theorem r2486S2560N148 : Budget r2486Packed 2486 r2486Den 2560 148 3958 := @join r2486Packed 2486 r2486Den 2560 128 20 3934 24 r2486S2560N128 r2486S2688N20
private theorem r2486S2304N404 : Budget r2486Packed 2486 r2486Den 2304 404 5556 := @join r2486Packed 2486 r2486Den 2304 256 148 1598 3958 r2486S2304N256 r2486S2560N148
theorem r2486Part3 : Budget r2486Packed 2486 r2486Den 2304 404 5556 := r2486S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
